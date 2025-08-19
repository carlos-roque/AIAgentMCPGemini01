'use client'

import { useState, useEffect, useRef } from 'react'
import axios from 'axios'

interface Message {
  id: string
  text: string
  sender: 'user' | 'assistant'
  timestamp: Date
  toolsUsed?: string[]
}

interface ChatResponse {
  response: string
  conversation_id: string
  tools_used: string[]
}

export default function Home() {
  const [messages, setMessages] = useState<Message[]>([
    {
      id: '1',
      text: 'Hello! I\'m your Neo4j Project Management Assistant. I can help you explore and analyze your project data stored in the graph database. Try asking me about:\n\n• "Show me all projects"\n• "What tasks are in the Website Redesign project?"\n• "Find the critical path for PROJ-001"\n• "Which tasks can run in parallel?"\n• "Show me the database schema"',
      sender: 'assistant',
      timestamp: new Date()
    }
  ])
  const [inputText, setInputText] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [agentStatus, setAgentStatus] = useState<'unknown' | 'healthy' | 'unhealthy'>('unknown')
  const messagesEndRef = useRef<HTMLDivElement>(null)

  const AGENT_API_URL = process.env.NEXT_PUBLIC_AGENT_API_URL || 'http://localhost:8000'

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' })
  }, [messages])

  useEffect(() => {
    checkAgentHealth()
    const interval = setInterval(checkAgentHealth, 30000) // Check every 30 seconds
    return () => clearInterval(interval)
  }, [])

  const checkAgentHealth = async () => {
    try {
      const response = await axios.get(`${AGENT_API_URL}/health`)
      setAgentStatus(response.data.status === 'healthy' ? 'healthy' : 'unhealthy')
    } catch {
      setAgentStatus('unhealthy')
    }
  }

  const sendMessage = async () => {
    if (!inputText.trim() || isLoading) return

    const userMessage: Message = {
      id: Date.now().toString(),
      text: inputText.trim(),
      sender: 'user',
      timestamp: new Date()
    }

    setMessages(prev => [...prev, userMessage])
    setInputText('')
    setIsLoading(true)

    try {
      const response = await axios.post<ChatResponse>(`${AGENT_API_URL}/chat`, {
        message: userMessage.text,
        conversation_id: 'default'
      })

      const assistantMessage: Message = {
        id: (Date.now() + 1).toString(),
        text: response.data.response,
        sender: 'assistant',
        timestamp: new Date(),
        toolsUsed: response.data.tools_used
      }

      setMessages(prev => [...prev, assistantMessage])
    } catch (error) {
      const errorMessage: Message = {
        id: (Date.now() + 1).toString(),
        text: 'Sorry, I encountered an error while processing your request. Please make sure the agent service is running and try again.',
        sender: 'assistant',
        timestamp: new Date()
      }
      setMessages(prev => [...prev, errorMessage])
    } finally {
      setIsLoading(false)
    }
  }

  const handleKeyPress = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault()
      sendMessage()
    }
  }

  return (
    <main className="flex-1 flex flex-col">
      {/* Status Bar */}
      <div className="bg-white border-b px-4 py-2">
        <div className="flex items-center justify-between max-w-7xl mx-auto">
          <div className="flex items-center space-x-2">
            <div className={`w-3 h-3 rounded-full ${
              agentStatus === 'healthy' ? 'bg-green-500' : 
              agentStatus === 'unhealthy' ? 'bg-red-500' : 'bg-yellow-500'
            }`}></div>
            <span className="text-sm text-gray-600">
              Agent Status: {agentStatus === 'healthy' ? 'Connected' : agentStatus === 'unhealthy' ? 'Disconnected' : 'Checking...'}
            </span>
          </div>
          <div className="text-sm text-gray-500">
            Neo4j Graph Database • Project Management
          </div>
        </div>
      </div>

      {/* Chat Messages */}
      <div className="flex-1 overflow-y-auto p-4 chat-container">
        <div className="max-w-4xl mx-auto space-y-4">
          {messages.map((message) => (
            <div
              key={message.id}
              className={`flex ${message.sender === 'user' ? 'justify-end' : 'justify-start'}`}
            >
              <div className={`message-bubble ${
                message.sender === 'user' ? 'user-message' : 'assistant-message'
              }`}>
                <div className="whitespace-pre-wrap">{message.text}</div>
                {message.toolsUsed && message.toolsUsed.length > 0 && (
                  <div className="mt-2 pt-2 border-t border-gray-100">
                    <div className="text-xs text-gray-500">
                      Tools used: {message.toolsUsed.map(tool => (
                        <span key={tool} className="bg-gray-100 px-2 py-1 rounded mr-1">
                          {tool}
                        </span>
                      ))}
                    </div>
                  </div>
                )}
                <div className={`text-xs mt-1 ${
                  message.sender === 'user' ? 'text-blue-100' : 'text-gray-400'
                }`}>
                  {message.timestamp.toLocaleTimeString()}
                </div>
              </div>
            </div>
          ))}
          
          {isLoading && (
            <div className="flex justify-start">
              <div className="message-bubble assistant-message">
                <div className="typing-indicator">
                  <div className="typing-dot"></div>
                  <div className="typing-dot" style={{ animationDelay: '0.2s' }}></div>
                  <div className="typing-dot" style={{ animationDelay: '0.4s' }}></div>
                </div>
                <div className="text-xs text-gray-400 mt-1">Agent is thinking...</div>
              </div>
            </div>
          )}
          
          <div ref={messagesEndRef} />
        </div>
      </div>

      {/* Input Area */}
      <div className="bg-white border-t p-4">
        <div className="max-w-4xl mx-auto">
          <div className="flex space-x-4">
            <div className="flex-1">
              <textarea
                value={inputText}
                onChange={(e) => setInputText(e.target.value)}
                onKeyPress={handleKeyPress}
                placeholder="Ask me about your projects, tasks, dependencies, or anything else about your Neo4j database..."
                className="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-neo4j-blue focus:border-transparent resize-none"
                rows={1}
                style={{ minHeight: '44px', maxHeight: '120px' }}
                disabled={isLoading || agentStatus !== 'healthy'}
              />
            </div>
            <button
              onClick={sendMessage}
              disabled={!inputText.trim() || isLoading || agentStatus !== 'healthy'}
              className="px-6 py-3 bg-neo4j-blue text-white rounded-lg hover:bg-blue-600 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
            >
              {isLoading ? 'Sending...' : 'Send'}
            </button>
          </div>
          
          <div className="mt-2 flex flex-wrap gap-2">
            {[
              'Show me all projects',
              'What tasks are in PROJ-001?',
              'Find critical path for Website Redesign',
              'Which tasks run in parallel?',
              'Show database schema'
            ].map((suggestion) => (
              <button
                key={suggestion}
                onClick={() => setInputText(suggestion)}
                disabled={isLoading || agentStatus !== 'healthy'}
                className="text-xs px-3 py-1 bg-gray-100 text-gray-600 rounded-full hover:bg-gray-200 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                {suggestion}
              </button>
            ))}
          </div>
        </div>
      </div>
    </main>
  )
}
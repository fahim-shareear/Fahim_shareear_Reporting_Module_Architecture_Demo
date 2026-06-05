import { useState } from 'react'
import axios from 'axios'

function Login({ setUser }) {
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState('')

  const handleLogin = async () => {
    try {
      const res = await axios.post('http://localhost:5000/api/login', { email, password })
      setUser({ token: res.data.token, name: res.data.name, id: res.data.id })
    } catch (err) {
      setError('Invalid email or password', err.message);
    }
  }

  return (
    <div style={styles.container}>
      <div style={styles.card}>
        <h2 style={styles.title}>Client Portal</h2>
        <p style={styles.subtitle}>Sign in to view your dashboard</p>
        {error && <p style={styles.error}>{error}</p>}
        <input
          style={styles.input}
          type="email"
          placeholder="Email"
          value={email}
          onChange={e => setEmail(e.target.value)}
        />
        <input
          style={styles.input}
          type="password"
          placeholder="Password"
          value={password}
          onChange={e => setPassword(e.target.value)}
        />
        <button style={styles.button} onClick={handleLogin}>
          Login
        </button>
        <p style={styles.hint}>Use: acme@client.com / password123</p>
      </div>
    </div>
  )
}

const styles = {
  container: {
    display: 'flex', justifyContent: 'center', alignItems: 'center',
    height: '100vh', background: '#f0f2f5'
  },
  card: {
    background: '#fff', padding: '40px', borderRadius: '12px',
    boxShadow: '0 4px 20px rgba(0,0,0,0.1)', width: '360px',
    display: 'flex', flexDirection: 'column', gap: '14px'
  },
  title: { margin: 0, fontSize: '24px', color: '#1a1a2e' },
  subtitle: { margin: 0, color: '#666', fontSize: '14px' },
  input: {
    padding: '12px', borderRadius: '8px', border: '1px solid #ddd',
    fontSize: '14px', outline: 'none'
  },
  button: {
    padding: '12px', borderRadius: '8px', background: '#4f46e5',
    color: '#fff', border: 'none', fontSize: '15px',
    cursor: 'pointer', fontWeight: 'bold'
  },
  error: { color: 'red', fontSize: '13px', margin: 0 },
  hint: { color: '#999', fontSize: '12px', margin: 0, textAlign: 'center' }
}

export default Login
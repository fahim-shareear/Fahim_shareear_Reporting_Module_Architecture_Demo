import { useEffect, useState } from 'react'
import axios from 'axios'
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  PieChart, Pie, Cell, Legend
} from 'recharts'

const COLORS = ['#4f46e5', '#06b6d4', '#10b981', '#f59e0b', '#ef4444']

function Dashboard({ user, setUser }) {
  const [summary, setSummary] = useState(null)
  const [campaigns, setCampaigns] = useState([])
  const [leads, setLeads] = useState([])
  const [content, setContent] = useState([])

  useEffect(() => {
    const id = user.id
    axios.get(`http://localhost:5000/api/summary/${id}`).then(r => setSummary(r.data))
    axios.get(`http://localhost:5000/api/campaigns/${id}`).then(r => setCampaigns(r.data))
    axios.get(`http://localhost:5000/api/leads/${id}`).then(r => setLeads(r.data))
    axios.get(`http://localhost:5000/api/content/${id}`).then(r => setContent(r.data))
  }, [user.id])

  const leadsChartData = leads.map(l => ({ name: l.source, leads: Number(l.count) }))
  const contentChartData = content.reduce((acc, c) => {
    const existing = acc.find(i => i.name === c.type)
    if (existing) existing.value++
    else acc.push({ name: c.type, value: 1 })
    return acc
  }, [])

  return (
    <div style={styles.page}>
      {/* Header */}
      <div style={styles.header}>
        <div>
          <h2 style={styles.headerTitle}>Welcome, {user.name} 👋</h2>
          <p style={styles.headerSub}>Here's your service delivery overview</p>
        </div>
        <button style={styles.logout} onClick={() => setUser(null)}>Logout</button>
      </div>

      {/* Summary Cards */}
      {summary && (
        <div style={styles.cards}>
          <div style={{...styles.card, borderTop: '4px solid #4f46e5'}}>
            <p style={styles.cardLabel}>Total Campaigns</p>
            <h3 style={styles.cardValue}>{summary.campaigns}</h3>
          </div>
          <div style={{...styles.card, borderTop: '4px solid #10b981'}}>
            <p style={styles.cardLabel}>Leads Generated</p>
            <h3 style={styles.cardValue}>{summary.leads}</h3>
          </div>
          <div style={{...styles.card, borderTop: '4px solid #06b6d4'}}>
            <p style={styles.cardLabel}>Content Published</p>
            <h3 style={styles.cardValue}>{summary.content}</h3>
          </div>
        </div>
      )}

      {/* Charts Row */}
      <div style={styles.chartsRow}>
        <div style={styles.chartBox}>
          <h4 style={styles.chartTitle}>Leads by Source</h4>
          <ResponsiveContainer width="100%" height={250}>
            <BarChart data={leadsChartData}>
              <CartesianGrid strokeDasharray="3 3" />
              <XAxis dataKey="name" />
              <YAxis />
              <Tooltip />
              <Bar dataKey="leads" fill="#4f46e5" radius={[6,6,0,0]} />
            </BarChart>
          </ResponsiveContainer>
        </div>

        <div style={styles.chartBox}>
          <h4 style={styles.chartTitle}>Content by Type</h4>
          <ResponsiveContainer width="100%" height={250}>
            <PieChart>
              <Pie data={contentChartData} dataKey="value" nameKey="name"
                cx="50%" cy="50%" outerRadius={90} label>
                {contentChartData.map((_, i) => (
                  <Cell key={i} fill={COLORS[i % COLORS.length]} />
                ))}
              </Pie>
              <Legend />
              <Tooltip />
            </PieChart>
          </ResponsiveContainer>
        </div>
      </div>

      {/* Campaigns Table */}
      <div style={styles.tableBox}>
        <h4 style={styles.chartTitle}>Campaigns</h4>
        <table style={styles.table}>
          <thead>
            <tr style={styles.thead}>
              <th style={styles.th}>Campaign Name</th>
              <th style={styles.th}>Status</th>
              <th style={styles.th}>Date</th>
            </tr>
          </thead>
          <tbody>
            {campaigns.map(c => (
              <tr key={c.id} style={styles.tr}>
                <td style={styles.td}>{c.name}</td>
                <td style={styles.td}>
                  <span style={{
                    ...styles.badge,
                    background: c.status === 'active' ? '#d1fae5' : '#e0e7ff',
                    color: c.status === 'active' ? '#065f46' : '#3730a3'
                  }}>
                    {c.status}
                  </span>
                </td>
                <td style={styles.td}>{new Date(c.created_at).toLocaleDateString()}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

const styles = {
  page: { minHeight: '100vh', background: '#f0f2f5', padding: '24px', fontFamily: 'Arial' },
  header: { display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '24px' },
  headerTitle: { margin: 0, fontSize: '22px', color: '#1a1a2e' },
  headerSub: { margin: 0, color: '#666', fontSize: '13px' },
  logout: { padding: '8px 18px', background: '#ef4444', color: '#fff', border: 'none', borderRadius: '8px', cursor: 'pointer' },
  cards: { display: 'flex', gap: '16px', marginBottom: '24px' },
  card: { flex: 1, background: '#fff', borderRadius: '10px', padding: '20px', boxShadow: '0 2px 8px rgba(0,0,0,0.07)' },
  cardLabel: { margin: '0 0 8px', color: '#666', fontSize: '13px' },
  cardValue: { margin: 0, fontSize: '32px', color: '#1a1a2e' },
  chartsRow: { display: 'flex', gap: '16px', marginBottom: '24px' },
  chartBox: { flex: 1, background: '#fff', borderRadius: '10px', padding: '20px', boxShadow: '0 2px 8px rgba(0,0,0,0.07)' },
  chartTitle: { margin: '0 0 16px', color: '#1a1a2e', fontSize: '15px' },
  tableBox: { background: '#fff', borderRadius: '10px', padding: '20px', boxShadow: '0 2px 8px rgba(0,0,0,0.07)' },
  table: { width: '100%', borderCollapse: 'collapse' },
  thead: { background: '#f8fafc' },
  th: { padding: '12px', textAlign: 'left', fontSize: '13px', color: '#666', borderBottom: '1px solid #eee' },
  tr: { borderBottom: '1px solid #f0f0f0' },
  td: { padding: '12px', fontSize: '14px', color: '#333' },
  badge: { padding: '4px 10px', borderRadius: '20px', fontSize: '12px', fontWeight: 'bold' }
}

export default Dashboard
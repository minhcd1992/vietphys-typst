import { Component, type ReactNode } from 'react';
import { createRoot } from 'react-dom/client';
import 'mathlive/static.css';
import './style.css';
import App from './App.tsx';

// Lỗi giao diện không được làm mất bài: bản tự lưu gần nhất mở lại được ở màn hình đầu.
class Guard extends Component<{ children: ReactNode }, { error: Error | null }> {
  state = { error: null as Error | null };
  static getDerivedStateFromError(error: Error) { return { error }; }
  render() {
    if (!this.state.error) return this.props.children;
    return <div className="crash"><h2>Giao diện gặp lỗi</h2><p>{this.state.error.message}</p><p>Bài đang soạn được tự lưu mỗi 15 giây. Nạp lại rồi chọn “Khôi phục”.</p><button className="primary" onClick={() => location.reload()}>Nạp lại</button></div>;
  }
}

createRoot(document.getElementById('root')!).render(<Guard><App /></Guard>);

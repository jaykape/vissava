import type { Tab } from "./types"

type SidebarProps = {
    activeTab: Tab
    onTabChange: (tab: Tab) => void
}

export default function Sidebar({ activeTab, onTabChange }: SidebarProps) {
    return (
        <div className="sidebar">

            <div className="sidebar-logo">
              vissava
            </div>

            <button
              className={`sidebar-item ${activeTab === "newBill" ? "active" : ""}`}
              onClick={() => onTabChange("newBill")}
            >
              + New
            </button>

            <button
              className={`sidebar-item ${activeTab === "bills" ? "active" : ""}`}
              onClick={() => onTabChange("bills")}
            >
              Bills
            </button>

            <button
              className={`sidebar-item ${activeTab === "prices" ? "active" : ""}`}
              onClick={() => onTabChange("prices")}
            >
              Prices
            </button>

            <button
              className={`sidebar-item ${activeTab === "customers" ? "active" : ""}`}
              onClick={() => onTabChange("customers")}
            >
              Customers
            </button>

            <button
              className={`sidebar-item ${activeTab === "data" ? "active" : ""}`}
              onClick={() => onTabChange("data")}
            >
              Data
            </button>

            <button
              className={`sidebar-item ${activeTab === "chat" ? "active" : ""}`}
              onClick={() => onTabChange("chat")}
            >
              Chat
            </button>
        </div>
    )
}
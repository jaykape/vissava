import "./App.css"
import { useState } from "react"

import Sidebar from "./Sidebar"
import type { Tab } from "./types"

import NewBill from "./pages/NewBill/NewBill";
import Bills from "./pages/Bills/Bills";
import Prices from "./pages/Prices/Prices";
import Reports from "./pages/Reports/Reports";
import Data from "./pages/Data/Data";
import Chat from "./pages/Chat/Chat";



export default function App() {
  
  const [activeTab, setActiveTab] = useState<Tab>("newBill");

  return (
    <div className="app">
      <Sidebar activeTab={activeTab} onTabChange={setActiveTab} />
      
      <main>
        <div hidden={activeTab !== "newBill"} > 
          <NewBill />
        </div>

        <div hidden={activeTab !== "bills"} >
          <Bills />
        </div>

        <div hidden={activeTab !== "prices"} >
          <Prices />
        </div>

        <div hidden={activeTab !== "customers"} >
          <Reports />
        </div>

        <div hidden={activeTab !== "data"} >
          <Data />
        </div>

        <div hidden={activeTab !== "chat"} >
          <Chat />
        </div>
      </main>
    </div>
  )
}
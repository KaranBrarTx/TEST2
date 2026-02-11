class transaction:
    def __init__(self):
        self.items = {}  

    def add_item(self,id,user_id,amount,type):
        if id not in self.items.items():
            self.items[id] = {"user_id": user_id,"amount": amount ,"type": type}

    def filter_transactions(self,data,min_amount,txn_type):
        lists=[x for x in data.items() if x["amount"]>min_amount and x["type"]==txn_type]
        
        return lists
    

    def calculate_user_balances(self,transactions,amt):
        trans_type=transactions["type"]
        try:
            if len(transactions)==0:
                ValueError ("Enter valid transactions.")
            if trans_type=="credit":
                transactions["amount"]+=amt
            elif trans_type=="debit":
                transactions["amount"]-=amt
        except:
            ValueError ("Keys not entered correctly!")

    def transaction_report(self,transactions):
        total_cred= sum(item["amount"] for item in self.transactions.values() if self.transactions["type"=="credit"])
        
        total_debit= sum(item["amount"] for item in self.transactions.values() if self.transactions["type"=="debit"])
        final_output={"total_transactions": len(transactions),
                      "total_credit": sum(total_cred),
                      "total_debit":sum(total_debit),
                      "net_flow":(total_cred-total_debit)}
        
        return final_output

t1=transaction()
t1.add_item(1111,1,1000,"credit")
t1.filter_transactions(t1,1000,"credit")
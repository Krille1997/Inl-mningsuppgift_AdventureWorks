import matplotlib.pyplot as plt

class AnalysFig:

    def __init__(self, df):
        self.df = df

    def sales_product(self):
        fig, ax = plt.subplots(figsize=(12,6))

        bars = ax.bar(self.df['CategoryNames'], self.df['Totalsales'], alpha=0.8)

        for bar in bars:
            height = bar.get_height()
        
            ax.text(
            bar.get_x() + bar.get_width()/2,
            height,
            f'{int(height)}',
            ha='center',
            va='bottom'
            )

        ax.set_title("Försäljning per produktkategori")
        ax.set_xlabel("Kategorier")
        ax.set_ylabel("Försäljningsbelopp")

        plt.show()
        fig.savefig("../Figures/sales_category", dpi=150)

    def sales_month(self):
        fig, ax = plt.subplots(figsize=(12, 6))

        ax.plot(self.df['Datum'], self.df['TotalSales'], marker='o')

        ax.set_title("Försäljning per månad")
        ax.set_xlabel("År och månad")
        ax.set_ylabel("Försäljningsbelopp i miljoner")

        plt.xticks(rotation=45)
        plt.tight_layout()
        plt.show()
        fig.savefig("../Figures/sales_date", dpi=150)

    def sales_region(self):
        fig, ax = plt.subplots(figsize=(12,6))

        bars = ax.bar(self.df['Region'], self.df['TotalSales'], alpha=0.8)

        for bar in bars:
            height = bar.get_height()
            ax.text(
                bar.get_x() + bar.get_width()/2,
                height,
                f'{int(height)}',
                ha='center',
                va='bottom'
            )

        ax.set_title("Försäljning per Region")
        ax.set_xlabel("Region")
        ax.set_ylabel("Försäljningsbelopp")

        plt.tight_layout()
        plt.show()
        fig.savefig("../Figures/sales_region", dpi=150)

    def customer_region(self):
        fig, ax = plt.subplots(figsize=(12, 6))

        bars = ax.bar(self.df['Region'], self.df['UniqueCustomers'], color='orange', alpha=0.8)

        for bar in bars:
            height = bar.get_height()
            ax.text(
                bar.get_x() + bar.get_width()/2,
                height,
                f'{int(height)}',
                ha='center',
                va='bottom'
            )

        ax.set_title("Antal unika kunder per region")
        ax.set_xlabel("Region")
        ax.set_ylabel("Antal kunder")

        plt.tight_layout()
        plt.show()
        fig.savefig("../Figures/UniqueCustomers_region", dpi=150)
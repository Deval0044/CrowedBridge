<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payouts.aspx.cs" Inherits="CrowedBridge.Creator.Payouts" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payout &amp; Local Banking — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; flex-direction: column; min-height: 100vh; }

        .top-bar { padding: 22px 48px 0; max-width: 1200px; width: 100%; margin: 0 auto; }
        .back-link { color: #B45309; text-decoration: none; font-size: 13px; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; }

        .main { flex: 1; max-width: 1200px; width: 100%; margin: 18px auto 48px; padding: 0 48px; }
        .page-title { font-size: 32px; font-weight: 800; margin-bottom: 6px; color: #18181B; }
        .page-sub { font-size: 14px; color: #71717A; margin-bottom: 28px; }

        .grid-layout { display: grid; grid-template-columns: 340px 1fr; gap: 24px; align-items: start; }

        /* Left Column: Bank Details Card + Info Box */
        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 24px; }
        .card-head { display: flex; align-items: center; gap: 10px; font-size: 17px; font-weight: 800; margin-bottom: 20px; }
        .ico-orange { color: #FA6400; font-size: 18px; }

        .f-group { margin-bottom: 16px; }
        .f-lbl { display: block; font-size: 12px; font-weight: 700; color: #18181B; margin-bottom: 6px; }
        .f-inp { width: 100%; padding: 10px 12px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 13px; color: #3F3F46; background: #FFFFFF; }
        .f-inp:focus { outline: none; border-color: #FA6400; }

        .btn-save { width: 100%; background: #FA6400; color: #FFFFFF; border: none; padding: 11px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; margin-top: 6px; }
        .btn-save:hover { background: #E05A00; }

        .info-box { background: #F4F2EE; border: 1px solid #E4E4E7; border-radius: 12px; padding: 16px; margin-top: 16px; display: flex; gap: 10px; align-items: flex-start; font-size: 12px; color: #52525B; line-height: 1.5; }
        .msg-ok { display: block; background: #ECFDF5; color: #059669; padding: 9px 12px; border-radius: 8px; font-size: 12px; font-weight: 700; margin-bottom: 14px; }

        /* Right Column: Payout History Card */
        .hist-top { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn-export { background: #FFFFFF; border: 1px solid #E4E4E7; color: #18181B; padding: 7px 14px; border-radius: 8px; font-size: 12px; font-weight: 700; cursor: pointer; }
        .btn-export:hover { background: #FAF9F6; }

        table.payout-tbl { width: 100%; border-collapse: collapse; }
        table.payout-tbl th { text-align: left; padding: 12px 14px; font-size: 12px; color: #71717A; font-weight: 700; border-bottom: 1px solid #E4E4E7; }
        table.payout-tbl td { padding: 16px 14px; border-bottom: 1px solid #F4F4F5; font-size: 13px; color: #18181B; }
        .amt-bold { font-weight: 800; }
        .utr-mono { font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace; font-size: 12px; color: #52525B; }

        .badge-proc { display: inline-flex; align-items: center; gap: 4px; background: #ECFDF5; color: #059669; border: 1px solid #A7F3D0; padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 700; }
        .badge-init { display: inline-flex; align-items: center; gap: 4px; background: #FFF7ED; color: #EA580C; border: 1px solid #FED7AA; padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 700; }

        /* Footer */
        .footer { background: #FFFFFF; border-top: 1px solid #E4E4E7; padding: 26px 48px; display: flex; justify-content: space-between; align-items: center; }
        .f-brand { font-size: 18px; font-weight: 800; color: #B45309; margin-bottom: 4px; }
        .f-copy { font-size: 12px; color: #71717A; }
        .f-links a { margin-left: 20px; text-decoration: none; color: #52525B; font-size: 13px; }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; flex-direction:column; min-height:100vh;">
        <div class="top-bar">
            <a href="Dashboard.aspx" class="back-link">&larr; Back to Creator Dashboard</a>
        </div>

        <main class="main">
            <h1 class="page-title">Payout &amp; Local Banking</h1>
            <p class="page-sub">Manage your bank accounts and view payout history for your CrowdBridge campaigns.</p>

            <div class="grid-layout">
                <!-- Left Column: Bank Details + Info Notice -->
                <div>
                    <div class="card">
                        <div class="card-head">
                            <span class="ico-orange">&#127974;</span>
                            <span>Bank Details</span>
                        </div>

                        <asp:Label ID="lblMsg" runat="server" CssClass="msg-ok" Visible="false"></asp:Label>

                        <div class="f-group">
                            <label class="f-lbl">Account Holder Name</label>
                            <asp:TextBox ID="txtHolderName" runat="server" CssClass="f-inp" placeholder="John Doe"></asp:TextBox>
                        </div>

                        <div class="f-group">
                            <label class="f-lbl">Bank Name</label>
                            <asp:TextBox ID="txtBankName" runat="server" CssClass="f-inp" placeholder="State Bank of India"></asp:TextBox>
                        </div>

                        <div class="f-group">
                            <label class="f-lbl">Account Number</label>
                            <asp:TextBox ID="txtAccountNumber" runat="server" CssClass="f-inp" placeholder="123456789012"></asp:TextBox>
                        </div>

                        <div class="f-group">
                            <label class="f-lbl">IFSC Code</label>
                            <asp:TextBox ID="txtIFSC" runat="server" CssClass="f-inp" placeholder="SBIN0001234"></asp:TextBox>
                        </div>

                        <asp:Button ID="btnSaveBank" runat="server" Text="Save Bank Details" CssClass="btn-save" OnClick="btnSaveBank_Click" />
                    </div>

                    <div class="info-box">
                        <span>&#9432;</span>
                        <span>Payouts are processed weekly. Ensure your IFSC code is correct to avoid delays in transferring funds to your local bank.</span>
                    </div>
                </div>

                <!-- Right Column: Payout History -->
                <div class="card" style="min-height: 440px;">
                    <div class="hist-top">
                        <div class="card-head" style="margin-bottom:0;">
                            <span class="ico-orange">&#8634;</span>
                            <span>Payout History</span>
                        </div>
                        <asp:Button ID="btnExport" runat="server" Text="&#8681; Export" CssClass="btn-export" OnClick="btnExport_Click" />
                    </div>

                    <asp:GridView ID="gvPayouts" runat="server" AutoGenerateColumns="False" CssClass="payout-tbl" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="Date">
                                <ItemTemplate><%# Convert.ToDateTime(Eval("PayoutDate")).ToString("dd MMM, yyyy") %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Amount (&#x20B9;)">
                                <ItemTemplate><span class="amt-bold">&#x20B9;<%# Convert.ToDecimal(Eval("Amount")).ToString("N0") %></span></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="UTR Reference">
                                <ItemTemplate><span class="utr-mono"><%# Eval("UTRReference") %></span></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# Eval("Status").ToString() == "Processed" ? "badge-proc" : "badge-init" %>'>
                                        <%# Eval("Status").ToString() == "Processed" ? "&#10003; Processed" : "&#8943; Initiated" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </main>

        <footer class="footer">
            <div>
                <div class="f-brand">CrowdBridge</div>
                <div class="f-copy">&copy; 2026 CrowdBridge India. Empowering communities together.</div>
            </div>
            <div class="f-links">
                <a href="../Home/LearnMore.aspx">Support</a>
                <a href="../Home/LearnMore.aspx">About Us</a>
            </div>
        </footer>
    </form>
</body>
</html>
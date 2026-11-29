namespace Evently.Helpers
{
    // thin strip on the right edge that shows or hides a side panel
    public class CollapsibleSidebar
    {
        private Panel barPanel = new Panel();
        private Panel borderPanel = new Panel();
        private Button toggleButton = new Button();
        private Panel sidePanel = new Panel();
        private ToolTip toolTip = new ToolTip();

        public static void Attach(Panel contentPanel, Panel sidePanel)
        {
            CollapsibleSidebar sidebar = new CollapsibleSidebar();
            sidebar.sidePanel = sidePanel;
            sidebar.CreateBar();
            sidebar.PlaceBar(contentPanel);
        }

        private void CreateBar()
        {
            this.barPanel.Dock = DockStyle.Right;
            this.barPanel.Width = 30;
            this.barPanel.BackColor = Color.White;

            // hairline so the strip reads as part of the panel edge
            this.borderPanel.Dock = DockStyle.Left;
            this.borderPanel.Width = 1;
            this.borderPanel.BackColor = Color.FromArgb(224, 224, 224);

            this.toggleButton.Dock = DockStyle.Fill;
            this.toggleButton.FlatStyle = FlatStyle.Flat;
            this.toggleButton.FlatAppearance.BorderSize = 0;
            this.toggleButton.FlatAppearance.MouseOverBackColor = Color.FromArgb(218, 230, 245);
            this.toggleButton.FlatAppearance.MouseDownBackColor = Color.FromArgb(198, 216, 238);
            this.toggleButton.BackColor = Color.White;
            this.toggleButton.ForeColor = Color.FromArgb(43, 87, 154);
            this.toggleButton.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            this.toggleButton.Text = "›";
            this.toggleButton.Cursor = Cursors.Hand;
            this.toggleButton.TabStop = false;
            this.toggleButton.AccessibleName = "Collapse details panel";
            this.toggleButton.Click += this.ToggleButton_Click;

            this.toolTip.SetToolTip(this.toggleButton, "Collapse details panel");

            this.barPanel.Controls.Add(this.toggleButton);
            this.barPanel.Controls.Add(this.borderPanel);
        }

        private void PlaceBar(Panel contentPanel)
        {
            int sideIndex = contentPanel.Controls.GetChildIndex(this.sidePanel);

            contentPanel.Controls.Add(this.barPanel);
            // a higher child index docks first, so this keeps the bar on the far right
            contentPanel.Controls.SetChildIndex(this.barPanel, sideIndex + 1);
        }

        private void ToggleButton_Click(object? sender, EventArgs e)
        {
            this.sidePanel.Visible = !this.sidePanel.Visible;

            if (this.sidePanel.Visible)
            {
                this.toggleButton.Text = "›";
                this.toggleButton.AccessibleName = "Collapse details panel";
                this.toolTip.SetToolTip(this.toggleButton, "Collapse details panel");
            }
            else
            {
                this.toggleButton.Text = "‹";
                this.toggleButton.AccessibleName = "Expand details panel";
                this.toolTip.SetToolTip(this.toggleButton, "Expand details panel");
            }
        }
    }
}

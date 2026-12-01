#nullable disable
namespace Evently.Forms
{
    partial class MainForm
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null)) components.Dispose();
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.headerPanel = new System.Windows.Forms.Panel();
            this.titleLabel = new System.Windows.Forms.Label();
            this.heroSublineLabel = new System.Windows.Forms.Label();
            this.signedInLabel = new System.Windows.Forms.Label();
            this.contentPanel = new System.Windows.Forms.Panel();
            this.contentPlaceholderPanel = new System.Windows.Forms.Panel();
            this.menuPanel = new System.Windows.Forms.FlowLayoutPanel();
            this.eventsButton = new System.Windows.Forms.Button();
            this.attendeesButton = new System.Windows.Forms.Button();
            this.managersButton = new System.Windows.Forms.Button();
            this.reviewsButton = new System.Windows.Forms.Button();
            this.dashboardButton = new System.Windows.Forms.Button();
            this.usersButton = new System.Windows.Forms.Button();
            this.currentUserLabel = new System.Windows.Forms.Label();
            this.logoutButton = new System.Windows.Forms.Button();
            this.sidebarHeaderLabel = new System.Windows.Forms.Label();
            this.bullet1Label = new System.Windows.Forms.Label();
            this.bullet2Label = new System.Windows.Forms.Label();
            this.bullet3Label = new System.Windows.Forms.Label();
            this.sidebarFooterLabel = new System.Windows.Forms.Label();
            this.headerPanel.SuspendLayout();
            this.contentPanel.SuspendLayout();
            this.menuPanel.SuspendLayout();
            this.SuspendLayout();
            // headerPanel
            this.headerPanel.BackColor = System.Drawing.Color.FromArgb(43, 87, 154);
            this.headerPanel.Controls.Add(this.titleLabel);
            this.headerPanel.Controls.Add(this.heroSublineLabel);
            this.headerPanel.Controls.Add(this.signedInLabel);
            this.headerPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.headerPanel.Location = new System.Drawing.Point(0, 0);
            this.headerPanel.Name = "headerPanel";
            this.headerPanel.Padding = new System.Windows.Forms.Padding(12, 0, 12, 0);
            this.headerPanel.Size = new System.Drawing.Size(1280, 64);
            this.headerPanel.TabIndex = 0;
            // titleLabel
            this.titleLabel.Anchor = System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left | System.Windows.Forms.AnchorStyles.Right;
            this.titleLabel.AutoSize = false;
            this.titleLabel.BackColor = System.Drawing.Color.Transparent;
            this.titleLabel.Font = new System.Drawing.Font("Segoe UI", 18F, System.Drawing.FontStyle.Bold);
            this.titleLabel.ForeColor = System.Drawing.Color.White;
            this.titleLabel.Location = new System.Drawing.Point(0, 4);
            this.titleLabel.Name = "titleLabel";
            this.titleLabel.Size = new System.Drawing.Size(1280, 34);
            this.titleLabel.TabIndex = 0;
            this.titleLabel.Text = "Evently";
            this.titleLabel.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // heroSublineLabel
            this.heroSublineLabel.Anchor = System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left | System.Windows.Forms.AnchorStyles.Right;
            this.heroSublineLabel.AutoSize = false;
            this.heroSublineLabel.BackColor = System.Drawing.Color.Transparent;
            this.heroSublineLabel.Font = new System.Drawing.Font("Segoe UI", 10F);
            this.heroSublineLabel.ForeColor = System.Drawing.Color.FromArgb(218, 230, 245);
            this.heroSublineLabel.Location = new System.Drawing.Point(0, 38);
            this.heroSublineLabel.Name = "heroSublineLabel";
            this.heroSublineLabel.Size = new System.Drawing.Size(1280, 20);
            this.heroSublineLabel.TabIndex = 2;
            this.heroSublineLabel.Text = "Register attendees, issue QR tickets, and monitor venue capacity in real time.";
            this.heroSublineLabel.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // signedInLabel
            this.signedInLabel.AutoSize = false;
            this.signedInLabel.BackColor = System.Drawing.Color.Transparent;
            this.signedInLabel.Dock = System.Windows.Forms.DockStyle.Right;
            this.signedInLabel.ForeColor = System.Drawing.Color.White;
            this.signedInLabel.Location = new System.Drawing.Point(1036, 0);
            this.signedInLabel.Name = "signedInLabel";
            this.signedInLabel.Size = new System.Drawing.Size(220, 64);
            this.signedInLabel.TabIndex = 1;
            this.signedInLabel.Text = "";
            this.signedInLabel.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            // contentPanel
            this.contentPanel.BackColor = System.Drawing.Color.White;
            this.contentPanel.Controls.Add(this.contentPlaceholderPanel);
            this.contentPanel.Controls.Add(this.menuPanel);
            this.contentPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.contentPanel.Location = new System.Drawing.Point(0, 64);
            this.contentPanel.Name = "contentPanel";
            this.contentPanel.Padding = new System.Windows.Forms.Padding(12);
            this.contentPanel.Size = new System.Drawing.Size(1280, 656);
            this.contentPanel.TabIndex = 1;
            // contentPlaceholderPanel
            this.contentPlaceholderPanel.BackColor = System.Drawing.Color.White;
            this.contentPlaceholderPanel.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.contentPlaceholderPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.contentPlaceholderPanel.Location = new System.Drawing.Point(248, 12);
            this.contentPlaceholderPanel.Name = "contentPlaceholderPanel";
            this.contentPlaceholderPanel.Size = new System.Drawing.Size(1020, 632);
            this.contentPlaceholderPanel.TabIndex = 1;
            // menuPanel
            this.menuPanel.AutoScroll = true;
            this.menuPanel.BackColor = System.Drawing.Color.FromArgb(249, 249, 249);
            this.menuPanel.Controls.Add(this.dashboardButton);
            this.menuPanel.Controls.Add(this.eventsButton);
            this.menuPanel.Controls.Add(this.attendeesButton);
            this.menuPanel.Controls.Add(this.managersButton);
            this.menuPanel.Controls.Add(this.reviewsButton);
            this.menuPanel.Controls.Add(this.usersButton);
            this.menuPanel.Controls.Add(this.currentUserLabel);
            this.menuPanel.Controls.Add(this.logoutButton);
            this.menuPanel.Controls.Add(this.sidebarHeaderLabel);
            this.menuPanel.Controls.Add(this.bullet1Label);
            this.menuPanel.Controls.Add(this.bullet2Label);
            this.menuPanel.Controls.Add(this.bullet3Label);
            this.menuPanel.Controls.Add(this.sidebarFooterLabel);
            this.menuPanel.Dock = System.Windows.Forms.DockStyle.Left;
            this.menuPanel.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.menuPanel.Location = new System.Drawing.Point(12, 12);
            this.menuPanel.Name = "menuPanel";
            this.menuPanel.Padding = new System.Windows.Forms.Padding(0, 0, 16, 0);
            this.menuPanel.Size = new System.Drawing.Size(236, 632);
            this.menuPanel.TabIndex = 0;
            this.menuPanel.WrapContents = false;
            // eventsButton
            // eventsButton
            this.eventsButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_events, new System.Drawing.Size(18, 18));
            this.eventsButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.eventsButton.Location = new System.Drawing.Point(3, 52);
            this.eventsButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.eventsButton.Name = "eventsButton";
            this.eventsButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.eventsButton.Size = new System.Drawing.Size(200, 40);
            this.eventsButton.TabIndex = 1;
            this.eventsButton.Text = "  Events";
            this.eventsButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.eventsButton.UseVisualStyleBackColor = true;
            this.eventsButton.Click += new System.EventHandler(this.EventsButton_Click);
            // attendeesButton
            this.attendeesButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_attendees, new System.Drawing.Size(18, 18));
            this.attendeesButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.attendeesButton.Location = new System.Drawing.Point(3, 100);
            this.attendeesButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.attendeesButton.Name = "attendeesButton";
            this.attendeesButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.attendeesButton.Size = new System.Drawing.Size(200, 40);
            this.attendeesButton.TabIndex = 2;
            this.attendeesButton.Text = "  Attendees";
            this.attendeesButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.attendeesButton.UseVisualStyleBackColor = true;
            this.attendeesButton.Click += new System.EventHandler(this.AttendeesButton_Click);
            // managersButton
            this.managersButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_managers, new System.Drawing.Size(18, 18));
            this.managersButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.managersButton.Location = new System.Drawing.Point(3, 148);
            this.managersButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.managersButton.Name = "managersButton";
            this.managersButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.managersButton.Size = new System.Drawing.Size(200, 40);
            this.managersButton.TabIndex = 3;
            this.managersButton.Text = "  Managers";
            this.managersButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.managersButton.UseVisualStyleBackColor = true;
            this.managersButton.Click += new System.EventHandler(this.ManagersButton_Click);
            // reviewsButton
            this.reviewsButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_reviews, new System.Drawing.Size(18, 18));
            this.reviewsButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.reviewsButton.Location = new System.Drawing.Point(3, 196);
            this.reviewsButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.reviewsButton.Name = "reviewsButton";
            this.reviewsButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.reviewsButton.Size = new System.Drawing.Size(200, 40);
            this.reviewsButton.TabIndex = 4;
            this.reviewsButton.Text = "  Reviews";
            this.reviewsButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.reviewsButton.UseVisualStyleBackColor = true;
            this.reviewsButton.Click += new System.EventHandler(this.ReviewsButton_Click);
            // dashboardButton
            this.dashboardButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_dashboard, new System.Drawing.Size(18, 18));
            this.dashboardButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.dashboardButton.Location = new System.Drawing.Point(3, 4);
            this.dashboardButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.dashboardButton.Name = "dashboardButton";
            this.dashboardButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.dashboardButton.Size = new System.Drawing.Size(200, 40);
            this.dashboardButton.TabIndex = 0;
            this.dashboardButton.Text = "  Live Dashboard";
            this.dashboardButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.dashboardButton.UseVisualStyleBackColor = true;
            this.dashboardButton.Click += new System.EventHandler(this.DashboardButton_Click);
            // usersButton
            this.usersButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_users, new System.Drawing.Size(18, 18));
            this.usersButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.usersButton.Location = new System.Drawing.Point(3, 244);
            this.usersButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.usersButton.Name = "usersButton";
            this.usersButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.usersButton.Size = new System.Drawing.Size(200, 40);
            this.usersButton.TabIndex = 5;
            this.usersButton.Text = "  Manage Users";
            this.usersButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.usersButton.UseVisualStyleBackColor = true;
            this.usersButton.Click += new System.EventHandler(this.UsersButton_Click);
            // currentUserLabel
            this.currentUserLabel.AutoSize = true;
            this.currentUserLabel.Font = new System.Drawing.Font("Segoe UI", 9F, System.Drawing.FontStyle.Regular);
            this.currentUserLabel.ForeColor = System.Drawing.Color.FromArgb(95, 95, 95);
            this.currentUserLabel.Location = new System.Drawing.Point(6, 340);
            this.currentUserLabel.Margin = new System.Windows.Forms.Padding(6, 16, 3, 4);
            this.currentUserLabel.MaximumSize = new System.Drawing.Size(200, 0);
            this.currentUserLabel.Name = "currentUserLabel";
            this.currentUserLabel.Size = new System.Drawing.Size(73, 15);
            this.currentUserLabel.TabIndex = 7;
            this.currentUserLabel.Text = "Signed in as:";
            // logoutButton
            this.logoutButton.Image = new System.Drawing.Bitmap(global::Evently.Properties.Resources.icon_logout, new System.Drawing.Size(18, 18));
            this.logoutButton.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.logoutButton.Location = new System.Drawing.Point(3, 363);
            this.logoutButton.Margin = new System.Windows.Forms.Padding(3, 4, 3, 4);
            this.logoutButton.Name = "logoutButton";
            this.logoutButton.Padding = new System.Windows.Forms.Padding(10, 0, 0, 0);
            this.logoutButton.Size = new System.Drawing.Size(200, 40);
            this.logoutButton.TabIndex = 8;
            this.logoutButton.Text = "  Logout";
            this.logoutButton.TextImageRelation = System.Windows.Forms.TextImageRelation.ImageBeforeText;
            this.logoutButton.UseVisualStyleBackColor = true;
            this.logoutButton.Click += new System.EventHandler(this.LogoutButton_Click);
            // sidebarHeaderLabel
            this.sidebarHeaderLabel.AutoSize = true;
            this.sidebarHeaderLabel.Font = new System.Drawing.Font("Segoe UI", 9F, System.Drawing.FontStyle.Bold);
            this.sidebarHeaderLabel.ForeColor = System.Drawing.Color.FromArgb(95, 95, 95);
            this.sidebarHeaderLabel.Location = new System.Drawing.Point(6, 420);
            this.sidebarHeaderLabel.Margin = new System.Windows.Forms.Padding(6, 20, 3, 6);
            this.sidebarHeaderLabel.Name = "sidebarHeaderLabel";
            this.sidebarHeaderLabel.Size = new System.Drawing.Size(117, 15);
            this.sidebarHeaderLabel.TabIndex = 8;
            this.sidebarHeaderLabel.Text = "Evently capabilities";
            // bullet1Label
            this.bullet1Label.AutoSize = true;
            this.bullet1Label.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.bullet1Label.ForeColor = System.Drawing.Color.FromArgb(95, 95, 95);
            this.bullet1Label.Location = new System.Drawing.Point(6, 443);
            this.bullet1Label.Margin = new System.Windows.Forms.Padding(6, 2, 3, 2);
            this.bullet1Label.Name = "bullet1Label";
            this.bullet1Label.Size = new System.Drawing.Size(184, 13);
            this.bullet1Label.TabIndex = 9;
            this.bullet1Label.Text = "• Issue and email unique QR tickets";
            // bullet2Label
            this.bullet2Label.AutoSize = true;
            this.bullet2Label.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.bullet2Label.ForeColor = System.Drawing.Color.FromArgb(95, 95, 95);
            this.bullet2Label.Location = new System.Drawing.Point(6, 460);
            this.bullet2Label.Margin = new System.Windows.Forms.Padding(6, 2, 3, 2);
            this.bullet2Label.Name = "bullet2Label";
            this.bullet2Label.Size = new System.Drawing.Size(155, 13);
            this.bullet2Label.TabIndex = 10;
            this.bullet2Label.Text = "• Scan attendees at entry and exit";
            // bullet3Label
            this.bullet3Label.AutoSize = true;
            this.bullet3Label.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.bullet3Label.ForeColor = System.Drawing.Color.FromArgb(95, 95, 95);
            this.bullet3Label.Location = new System.Drawing.Point(6, 477);
            this.bullet3Label.Margin = new System.Windows.Forms.Padding(6, 2, 3, 2);
            this.bullet3Label.Name = "bullet3Label";
            this.bullet3Label.Size = new System.Drawing.Size(162, 13);
            this.bullet3Label.TabIndex = 11;
            this.bullet3Label.Text = "• Enforce venue capacity limits";
            // sidebarFooterLabel
            this.sidebarFooterLabel.AutoSize = true;
            this.sidebarFooterLabel.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.sidebarFooterLabel.ForeColor = System.Drawing.Color.FromArgb(128, 128, 128);
            this.sidebarFooterLabel.Location = new System.Drawing.Point(6, 512);
            this.sidebarFooterLabel.Margin = new System.Windows.Forms.Padding(6, 20, 3, 2);
            this.sidebarFooterLabel.MaximumSize = new System.Drawing.Size(200, 0);
            this.sidebarFooterLabel.Name = "sidebarFooterLabel";
            this.sidebarFooterLabel.Size = new System.Drawing.Size(193, 26);
            this.sidebarFooterLabel.TabIndex = 12;
            this.sidebarFooterLabel.Text = "Local database keeps attendee records synchronized";
            // MainForm
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 17F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1280, 720);
            this.Font = new System.Drawing.Font("Segoe UI", 10F);
            this.Controls.Add(this.contentPanel);
            this.Controls.Add(this.headerPanel);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.Sizable;
            this.MaximizeBox = true;
            this.MinimumSize = new System.Drawing.Size(1024, 600);
            this.Name = "MainForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Evently - Main Menu";
            this.WindowState = System.Windows.Forms.FormWindowState.Maximized;
            this.headerPanel.ResumeLayout(false);
            this.headerPanel.PerformLayout();
            this.contentPanel.ResumeLayout(false);
            this.menuPanel.ResumeLayout(false);
            this.ResumeLayout(false);
            this.PerformLayout();
        }

        private System.Windows.Forms.Panel headerPanel;
        private System.Windows.Forms.Label titleLabel;
        private System.Windows.Forms.Label signedInLabel;
        private System.Windows.Forms.Panel contentPanel;
        private System.Windows.Forms.Panel contentPlaceholderPanel;
        private System.Windows.Forms.FlowLayoutPanel menuPanel;
        private System.Windows.Forms.Button eventsButton;
        private System.Windows.Forms.Button attendeesButton;
        private System.Windows.Forms.Button managersButton;
        private System.Windows.Forms.Button reviewsButton;
        private System.Windows.Forms.Button dashboardButton;
        private System.Windows.Forms.Button usersButton;
        private System.Windows.Forms.Label currentUserLabel;
        private System.Windows.Forms.Button logoutButton;
        private System.Windows.Forms.Label heroSublineLabel;
        private System.Windows.Forms.Label sidebarHeaderLabel;
        private System.Windows.Forms.Label bullet1Label;
        private System.Windows.Forms.Label bullet2Label;
        private System.Windows.Forms.Label bullet3Label;
        private System.Windows.Forms.Label sidebarFooterLabel;
    }
}

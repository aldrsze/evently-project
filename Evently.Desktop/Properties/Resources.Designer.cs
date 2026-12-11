using System.Drawing;
using System.Resources;

namespace Evently.Properties
{
    internal static class Resources
    {
        private static ResourceManager resourceManager;

        internal static ResourceManager ResourceManager
        {
            get
            {
                resourceManager ??= new ResourceManager("Evently.Properties.Resources", typeof(Resources).Assembly);
                return resourceManager;
            }
        }

        internal static Bitmap icon_events => (Bitmap)ResourceManager.GetObject(nameof(icon_events))!;
        internal static Bitmap icon_attendees => (Bitmap)ResourceManager.GetObject(nameof(icon_attendees))!;
        internal static Bitmap icon_managers => (Bitmap)ResourceManager.GetObject(nameof(icon_managers))!;
        internal static Bitmap icon_reviews => (Bitmap)ResourceManager.GetObject(nameof(icon_reviews))!;
        internal static Bitmap icon_dashboard => (Bitmap)ResourceManager.GetObject(nameof(icon_dashboard))!;
        internal static Bitmap icon_users => (Bitmap)ResourceManager.GetObject(nameof(icon_users))!;
        internal static Bitmap icon_logout => (Bitmap)ResourceManager.GetObject(nameof(icon_logout))!;
    }
}

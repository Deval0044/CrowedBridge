using System;

namespace CrowedBridge.Models
{
    // Base Class: Encapsulation & Inheritance
    public class BasePerson
    {
        public int Id { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }

        public virtual string GetRoleBadge()
        {
            return FullName + " (" + Email + ")";
        }
    }

    // Derived Class: Polymorphism (Method Overriding)
    public class AdminUser : BasePerson
    {
        public string AdminRole { get; set; }

        public override string GetRoleBadge()
        {
            return FullName + " [" + AdminRole + "]";
        }
    }

    // Generic Collection Item Model
    public class ActivityLogItem
    {
        public int LogID { get; set; }
        public string UserName { get; set; }
        public string Action { get; set; }
        public string TimeLabel { get; set; }
    }
}
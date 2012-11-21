From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 50851] New: Unable to connect Linux computer to Windows Vista
	over firewire - "old or out-of-date firmware"
Message-ID: <bug-50851-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Date: Wed, 21 Nov 2012 10:59:49 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=50851

           Summary: Unable to connect Linux computer to Windows Vista over
                    firewire - "old or out-of-date firmware"
           Product: Drivers
           Version: 2.5
    Kernel Version: 3.2.6
          Platform: All
        OS/Version: Linux
              Tree: Mainline
            Status: NEW
          Severity: normal
          Priority: P1
         Component: IEEE1394
        AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
        ReportedBy: konrads@smelkovs.com
        Regression: No


On Windows Vista (some builds), the system refuses to use the Linux firewire
device. Here are the error logs from Vista:
Log Name:      System
Source:        sbp2port
Date:          22/05/2012 17:59:17
Event ID:      25
Task Category: None
Level:         Error
Keywords:      Classic
User:          N/A
Computer:      OBFUSCATED
Description:
The driver has detected a device with old or out-of-date firmware.  The device
will not be used.
Event Xml:
<Event xmlns="http://schemas.microsoft.com/win/2004/08/events/event">
  <System>
    <Provider Name="sbp2port" />
    <EventID Qualifiers="49156">25</EventID>
    <Level>2</Level>
    <Task>0</Task>
    <Keywords>0x80000000000000</Keywords>
    <TimeCreated SystemTime="2012-05-22T16:59:17.279Z" />
    <EventRecordID>61706</EventRecordID>
    <Channel>System</Channel>
    <Computer>OBFUSCATED</Computer>
    <Security />
  </System>
  <EventData>
    <Data>\Device\Sbp2\Linux
Firewire&amp;UNKNOWN_MODEL&amp;0&amp;354fc000_0d4e3890_Instance00</Data>
   
<Binary>0F0000000100000000000000190004C0960300009C0000C000000000000000000000000000000000</Binary>
  </EventData>
</Event>

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are watching the assignee of the bug.




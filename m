Message-ID: <4061DC11.3000004@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: bus reset handler
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 11:07:04 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I've got cpu which recieves data over isoc firewire, does some 
processing, and then sends it out. The rcv and xmit run in different 
threads. My understanding, is that to deal elegantly with nodes dropping 
on and off the bus, I need to have a bus_reset_handler, at least for the 
xmit handle. It doesn't seem to be firing though. When I do change the 
bus (reboot one of the supplying devices), the xmit thread gets weird. 
Sometimes be restarting the thread, things will kind of work for a short 
spurt, but ultimately it never seems to really recover. I'm using 2.6.1 
with 1105 ieee1394 and 139 libraw. Given some of the traffic about the 
1394 problems in the latest 2.6.4 release, I've been a bit leary about 
trying that... maybe they're different issues though?

The code I use to setup the handler looks like:
...
     isoEjectionHandle = raw1394_new_handle_on_port(0);
     if(!isoEjectionHandle) return ERROR;

     if(raw1394_busreset_notify(isoEjectionHandle, RAW1394_NOTIFY_ON))
     {
         logPError("raw1394_busreset_notify");
         return ERROR;
     }
     raw1394_set_bus_reset_handler(isoEjectionHandle, resetEjectionHandler);
...

And then the handler itself looks like:

int32_t resetEjectionHandler(raw1394handle_t handle, uint32_t generation)
{
     logInfo("1394 xmit: reset detected");
     raw1394_iso_stop(isoEjectionHandle);
     raw1394_iso_shutdown(isoEjectionHandle);
     raw1394_update_generation(handle, generation);
     startFirewireEjection();
     return 0;
}

But it never fires, because I never see that logInfo show up in my log 
files.

I'll go get a latest 2.6.x build, and investigate whether the problem 
still exists, my hunch is that it will. I assume the 2.6.x releases are 
pretty up to date with the latest 1394 stuff? Also, I've been building 
preemptive, is this ok with the 1394 drivers?

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.





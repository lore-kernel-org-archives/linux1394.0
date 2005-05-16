Message-ID: <428937B4.4000009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: crash and reboot when two OHCI cards share an interrupt
References: <5bdc1c8b05041610207631bf4e@mail.gmail.com>
In-Reply-To: <5bdc1c8b05041610207631bf4e@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 17:16:53 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here is a repost so that we don't forget about this one...

Mark Knecht wrote to linux1394-user on 2005-04-16:
> [...] I currently have 3
> drives set up and am using 2 OHCI controllers. The system has been
> functional and stable albie with a few minor problems.
> 
>    Due to PCI slot limitations in the machine and how interrupts are
> routed I only had two choices:
> 
> CHOICE #1
> 
> OHCI #1 - private IRQ - 2 drives
> OHCI #2 - IRQ shared with another card - 1 drive
> 
> CHOICE #2
> 
> OHCI #1 & OHCI #2 - shared IRQ - OHCI #1 - 2 drives / OHCI #2 - 1drive
> 
> So I tried them both looking for what might work better. Up until this
> morning all the emails I've sent to the list have been with choice #1.
> This morning I tried choice #2. BIG MISTAKE.
> 
> With choice #2 when I attempt to mount any partition on a 1394 drive
> Linux completely crashes with a REBOOT!!! It's very scarey! Black
> screen. PC speaker beeps. BIOS counting memory.
> 
> Has anyone looked into IRQ sharing with multiple OHCI controllers and
> Linux-1394. Could there be a pretty big problem here?
> 
> kernel - 2.6.11-0.3rdt.rhfc2.ccrma
> 
> from here:
> 
> http://ccrma.stanford.edu/planetccrma/software/
> 
> OHCI cards - 1 ADS DigiDesign video certified, the other is a combo
> 1394/USB card.
> 
> All three drives are Oxford 911 I believe.
> 
> I don't know where to look for logs. The crash is so immediate that as
> soon as I double click the icon in Gnome I'm in BIOS rebooting. [...]

Archive of the thread: http://marc.theaimsgroup.com/?t=111367226500001
-- 
Stefan Richter
-=====-=-=-= -=-= =---=
http://arcgraph.de/sr/




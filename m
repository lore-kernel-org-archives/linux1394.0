Date: Mon, 30 Apr 2012 10:37:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120430103742.0c158153@stein>
In-Reply-To: <20120427223504.623b0a26@stein>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <20120427223504.623b0a26@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sf.net, Lei <ming.lei@canonical.com>, Anael <anael@free-h.org>, Ming

On Apr 27 Stefan Richter wrote:
> On Apr 21 Ayan George wrote:
> > I experimented with making the IsochronousCycleTimer failures a soft
> > error and this has the driver working for me without having to probe it
> > while the cable is connected.
> 
> Do you mean you can now boot (or modprobe) without any FireWire device
> attached, then plug a device in later, and it works fully like expected?
> 
> And two other questions:
> 
> Can you reliably suspend and resume the laptop now, i.e. are the
> presumably FireWire related hangs at suspend or resume (?) fixed now?
> 
> And what happens if you remove the QUIRK_NO_MSI flag for O2Micro
> controllers?  Maybe this is not needed anymore, or never really was needed.

I forgot:
To get MSI back, you can for example specify quirks=0x1000, i.e. set a
flag that is not used for an actual workaround.  quirks=0 on the other
hand would cause firewire-ohci to pick up the flag 0x10 from the built-in
quirks table.
-- 
Stefan Richter
-=====-===-- -=-- ====-
http://arcgraph.de/sr/


Date: Fri, 27 Apr 2012 23:39:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120427233936.0ac29d59@stein>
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
> > Would it make sense to introduce a workaround for this as a quirk or
> > parameter?  
> 
> Well, let's see.  We have got regAccessFail reports for three controllers:
[...]

PS:  And then there are the many controllers which would never throw a
regAccessFail and with which the checks for this flag is a wasted MMIO
read.  But if we omit that check for any other controller except O2Micro
ones, then we need to re-introduce the IRQ "handler" which asks observers
of this event to get in touch with the driver developers...

(We can omit the check safely on OHCI v1.0 controllers, and probably on
controllers of which we know that they can be EEPROM-programmed to work
either in v1.0 or v1.1 mode, e.g. Agere controllers.)
-- 
Stefan Richter
-=====-===-- -=-- ==-==
http://arcgraph.de/sr/


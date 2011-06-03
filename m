Date: Sat, 4 Jun 2011 00:29:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110604002938.78c85881@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Joel bourrigaud <joel@bourrigaud.info>
Cc: linux1394-devel@lists.sf.net, Maxime Boulaire <maxime@boulaire.com>

On May 31 Joel bourrigaud wrote:
> Hello,
> 
> i have encoutered the attached kernel panic error. It is written to 
> notify you then i do as a newbie. I have connected my DV video camera to 
> capture the video from my second boot W7. it was working good and then i 
> restart my pc on my first boot LINUX mint. as shown in attached picture 
> a blue screen of death (from linux) also call kernel panic appears. I 
> found the work around:
> shutdown the PC
> disconnected the 1394 cable
> power on the PC.
> 
> Be aware that a reboot does not work.
> 
> 
> I hope you have all information to help for debugging and that you will 
> find correction asap.
> 
> a frenchy newbie
> Bye bye

Hi Joel,

thank you for the report.  The message is 1.6 MB big which is a bit too
large to send it through the mailinglist.  This is why it got stuck in the
moderation queue; linux1394-devel is otherwise unmoderated.  I will try to
get the message forwarded from sf.net to myself.  If this doesn't work I
will get back to you.  (Hopefully you still have a copy of the screenshot.)

A couple of questions:

Which version of Linux Mint is it?
What model of camcorder do you have?
And which FireWire controller?  (As shown by the command "lspci -nn".)

Does the crash always happen if you have the camcorder connected at boot?
Does the crash also happen if you connect the camcorder later after the
system is finished booting and is running normally?
-- 
Stefan Richter
-=====-==-== -==- --=--
http://arcgraph.de/sr/


Subject: Re: Multiple LUNs Issue
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1050706071.3812.5.camel@Wizard>
References: <1050706071.3812.5.camel@Wizard>
Message-Id: <1050847129.24706.9.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 07:00:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-04-18 at 18:47, Mark Knecht wrote:
> Hi,
>    I'm sorry for not remembering who was dealing with this problem
> recently, and if you already know this, or have solved it, then I
> apologize for wasting bandwidth, but as I remember the problem someone
> was having, you had multiple devices in a 1394 drive box, but the kernel
> was seeing only the first one.

I was working on it with another individual. I actually have it working
with my device.

>    I'm building a kernel right now for Alsa sound stuff and noticed that
> the default option under SCSI Support 'Probe all LUNs on SCSI device'
> was set to no. It's not an issue for me, but made me remember this
> issue. 
> 
>    I'm just guessing that possibly your kernel is set up to only look at
> the first LUN?

This does not apply with current version of sbp2 multi-lun because I am
registering them with SCSI as discrete units. This is something Ben
wanted to change, and I tried. However, I find the
sbp2+bus_reset+nodemgr SCSI registration process strange and difficult
enough without adding true LUN support. Besides, its not like these are
true SCSI addresses anyway.







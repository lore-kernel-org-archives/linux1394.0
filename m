From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Kind Attention : IEEE1394 Help needed
References: <20050513091852.13155.qmail@web42405.mail.yahoo.com>
In-Reply-To: <20050513091852.13155.qmail@web42405.mail.yahoo.com>
MIME-Version: 1.0
Message-Id: <200505131951.47111.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 13 10:54:21 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Jhonson,

Am Freitag, 13. Mai 2005 11:18 schrieb Jhonson Knight:
> I am a beginner and start studying IEEE1394 but I cud
> not find good articles and tutorials on this topic.
You may read the ieee1394 standard you may find it on 
www.1394ta.org or you could read the Firewire book that 
is available from O'Reilley.

> can you please point me some link where I can get
> information and also the way I can learn Firewire from
> scratch, from architecture to developing Device driver
Why developing a firewire device driver while there is a 
generic driver that's called raw1394? There is a user space 
library (libraw1394), too. Everything you need to start 
interfacing your firewire device is available under 
www.linux1394.org. 
If you indeed want to develop a device driver start reading 
Allesandro Rubini's "Linux Device Driver" book (O'Reilley too). 
It's somewhat of a standard book in the field of Linux device
driver.

best regards
Matthias




From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030304101904.B5859@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046788175.10883.2.camel@dvd.dennedy.org> <20030304095731.C5788@morpheus> <1046790420.11056.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046790420.11056.5.camel@dvd.dennedy.org>; from dan@dennedy.org on Tue, Mar 04, 2003 at 10:07:00AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 07:32:00 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> > Not to put too fine a point on this, but AMDTP belongs in user-space,
> > period, end of story. If ALSA doesn't support user-space drivers, then
> > we need to fix ALSA :).
> 
> I think you missed the concept of the loopback driver. A loopback driver
> is generic, so it is the user space fix to ALSA that I am proposing. Are
> you familiar with vloopback? I use this driver along with libdc1394 to
> make a 1394 Digital Camera appear to be a V4L device.

I looked at vloopback - it's a kernel module. i.e. V4L applications
open it through the kernel VFS.

This would be OK as a stop-gap measure, but in the long term I think
it's best not to involve the kernel at all. (I'm coming from an "Alan
Cox" view here - i.e. the kernel should do only what it absolutely
needs to do). I don't have any problem with today's amdtp.o, since I
can't offer anyone an alternative yet :)

What I'm saying is, instead of opening "/dev/dsp" or whatever, the
ALSA libraries should dlopen("libiec61883.so") and directly call its
functions. We can teach ALSA how to do this if need be.

Regards,
Dan




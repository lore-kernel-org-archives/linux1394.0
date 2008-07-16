Message-ID: <20080716180502.3808.qmail@stuge.se>
Date: Wed, 16 Jul 2008 20:05:02 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: Packet-per-buffer support
References: <1216186903.5831.18.camel@pisces.mit.edu>
Mime-Version: 1.0
In-Reply-To: <1216186903.5831.18.camel@pisces.mit.edu>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, Jul 15, 2008 at 10:41:43PM -0700, David Moore wrote:
> Are both of the above locations acceptable to do that much CPU
> usage?

Without knowing anything about the juju structure I think the ioctl()
is a good place.


//Peter




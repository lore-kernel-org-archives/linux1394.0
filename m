Subject: Re: Packet-per-buffer support
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1216186903.5831.18.camel@pisces.mit.edu>
References: <1216186903.5831.18.camel@pisces.mit.edu>
Date: Wed, 16 Jul 2008 11:18:13 -0700
Message-Id: <1216232293.26078.3.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, 2008-07-15 at 22:41 -0700, David Moore wrote:
> - In the ioctl() call when userspace reads back the result of the
> interrupt and gets a copy of the headers, etc.
> 

Oops, this is a read() not an ioctl(), but my reasoning still applies.

-David





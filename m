From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: [2.6 patch] let IEEE1394 select NET
Message-Id: <20040529170826.48612cf9.rddunlap@osdl.org>
In-Reply-To: <40B922EC.8060708@myrealbox.com>
References: <200405291424.43982.theman@artemio.net>
	<20040529121408.GM16099@fs.tum.de>
	<20040529132356.A3014@flint.arm.linux.org.uk>
	<40B922EC.8060708@myrealbox.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 29 17:14:16 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andy Lutomirski <luto@myrealbox.com>
Cc: rmk+lkml@arm.linux.org.uk, theman@artemio.net, bcollins@debian.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Sat, 29 May 2004 16:55:24 -0700 Andy Lutomirski <luto@myrealbox.com> wrote:

| Russell King wrote:
| 
| > On Sat, May 29, 2004 at 02:14:08PM +0200, Adrian Bunk wrote:
| > 
| >>The following patch lets FireWire support automatically select 
| >>Networking support:
| > 
| > 
| > And so we get another fscking symbol which has a non-obvious way to
| > turn it off.
| > 
| 
| Is it possible to make xconfig and menuconfig show what has an option selected?

It's possible to "Show all options" and several other gui options
in xconfig.  I don't know of similar options in menuconfig.

The xconfig options are useful for debugging where options are
defined, what controls them, etc.

--
~Randy




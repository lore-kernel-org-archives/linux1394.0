From: Russell King <rmk+lkml@arm.linux.org.uk>
Subject: Re: [2.6 patch] let IEEE1394 select NET
Message-ID: <20040529132356.A3014@flint.arm.linux.org.uk>
References: <200405291424.43982.theman@artemio.net> <20040529121408.GM16099@fs.tum.de>
Mime-Version: 1.0
In-Reply-To: <20040529121408.GM16099@fs.tum.de>; from bunk@fs.tum.de on Sat, May 29, 2004 at 02:14:08PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 29 05:25:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: Artemio <theman@artemio.net>, bcollins@debian.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Sat, May 29, 2004 at 02:14:08PM +0200, Adrian Bunk wrote:
> The following patch lets FireWire support automatically select 
> Networking support:

And so we get another fscking symbol which has a non-obvious way to
turn it off.

-- 
Russell King
 Linux kernel    2.6 ARM Linux   - http://www.arm.linux.org.uk/
 maintainer of:  2.6 PCMCIA      - http://pcmcia.arm.linux.org.uk/
                 2.6 Serial core




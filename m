From: Robert Brockway <robert@timetraveller.org>
Subject: Re: kernel versions with working 1394?
In-Reply-To: <1056754328.745.16.camel@lappy2.localdomain>
Message-ID: <Pine.LNX.4.53.0306282336000.8787@blake.timetraveller.org>
References: <1056754328.745.16.camel@lappy2.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 28 20:39:17 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tal <tal@vextech.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 27 Jun 2003, tal wrote:

> I've now tried up to 2.4.21-ac4 (and a retro 2.4.20 with various rc

I'm using a vanilla 2.4.21 with XFS patches (likely no effecton 1394).
I had to use the rescan-scsi-bus.sh after connecting my device
(previously reloading sbp2 had been sufficient for the kernel to notice
the device) but now it works fine.  I use this device for backups too.

Rob

-- 
Robert Brockway B.Sc. email: robert@timetraveller.org  ICQ: 104781119
Linux counter project ID #16440 (http://counter.li.org)
"The earth is but one country and mankind its citizens" -Baha'u'llah




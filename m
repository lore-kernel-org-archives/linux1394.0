Subject: Re: eth1394 in 2.4.27 is not interoperable with 2.6.7
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040902141733.2AC1528CB4@ws1-1a.us4.outblaze.com>
References: <20040902141733.2AC1528CB4@ws1-1a.us4.outblaze.com>
Message-Id: <1094138888.2761.29.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  2 08:29:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Chernyshov <greengrass@writeme.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2004-09-02 at 07:17, Vladimir Chernyshov wrote:
> Hi,
> 
> Well, if it's not possible to include the proper fix into the official
> 2.4 kernels, why not include the wrong fix meanwhile? :-) Anyway,
> AFAIK the official fix is just a library to build a config ROM,
> according to instructions in the controller's driver (ohci1394 or
> other); and the wrong fix just is just the same thing done without the
> help of the library, and only in a particular controller's driver
> (ohci1394).

The proper fix for 2.4 is available to those who really need it; it's
part of the config-rom-2.4 branch.  There is no way that the wrong "fix"
will be come part of the official code.  I will not support its
inclusion, and though I cannot speak for the other developers on this
list, I doubt they would support its inclusion as well.

> 
> I think many people would be happy if the Linux IEEE1394 hosts would
> be interoperable at least with other Linux hosts, and not necessarily
> with competing operating systems :-)

And I think that following standards that allow for interoperability is
more important and will make even more people happy.  Not to mention,
the newer, correct code is more stable.
 
-- 
Steve Kinneberg





Subject: Re: Bus Info Block & Node Capabilities
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040302081523.21716.qmail@web21106.mail.yahoo.com>
References: <20040302081523.21716.qmail@web21106.mail.yahoo.com>
Message-Id: <1078242228.4681.19.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 08:08:10 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Phani Babu G." <phani_babu_99@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2004-03-02 at 00:15, Phani Babu G. wrote:
> Hi All,
>  
> I would like to know if there is any specific reason for defaulting
> some of the node capabilities instead of determining the node
> capabilities from the Bus Options regiester and then updating the same
> in the Bus Info Block.

The Bus Options register only exists on OHCI adapters and the OHCI chips
only set the max_rec and link speed.  The rest is up to software to
determine.  Flags for cycle master capable and isochronous capable
should probably come from the hardware level driver.  The other
capability bits are set where they should be.
 

-- 
Steve Kinneberg





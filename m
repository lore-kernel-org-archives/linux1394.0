Message-ID: <4F356D4D.7090308@redhat.com>
Date: Fri, 10 Feb 2012 11:17:33 -0800
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: 1394 sbp-2 target mode
References: <4F29934B.2040904@redhat.com>	<4F29951D.6070608@bootc.net>	<4F29997D.20101@redhat.com>	<4F2A64EF.3000700@bootc.net>	<1328761174.8326.99.camel@haakon2.linux-iscsi.org>	<4F3385E6.70604@bootc.net>	<20120209153001.5123fea2@stein>	<4F33F474.50809@bootc.net>
	<20120210005143.3a4a3f64@stein>
In-Reply-To: <20120210005143.3a4a3f64@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jerome Martin <jxm@risingtidesystems.com>, "Nicholas A. Bellinger" <nab@linux-iscsi.org>, target-devel <target-devel@vger.kernel.org>

On 02/09/2012 03:51 PM, Stefan Richter wrote:
> On Feb 09 Chris Boot wrote:
>> 1. Maps SAM target ports to IEEE-1212 units.
>> 2. Insists that a target port within the target framework is named using 
>> an EUI-64/GUID and exposes this in the IEEE-1212 unit directory's 
>> Unit_Unique_ID property.
> 
> So now we need to support unit unique ID in our initiator too.

I haven't really been getting the whole discussion while you guys speak
1394-ese, but does this mean that other initiators (Mac, Win) won't work
with our target unless they also support Unit_Unique_ID??

Thanks -- Regards -- Andy




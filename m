Subject: Re: Why are firewire writes significantly slower?
Mime-Version: 1.0 (Apple Message framework v553)
From: Ken Offer <koffer@arlut.utexas.edu>
In-Reply-To: <200502150834.j1F8YpkW025146@einhorn.in-berlin.de>
Message-Id: <CAEBC334-7F8E-11D9-B20C-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 12:21:25 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Somebody else at my workplace tried a test using dd to write to the 
firewire drive as a block device.  I don't remember what the results 
where, but they were less than stellar.

On Tuesday, February 15, 2005, at 02:35  AM, Stefan Richter wrote:

> I wrote:
>> ... but better check this too.
>
> PS2:
> Or write to a block device instead of files, thus avoid filesystem
> effects entirely. The block device should belong to an unmounted
> partition that is located at the same cylinders in all tests.
> -- 
> Stefan Richter
> -=====-=-=-= --=- -====
> http://arcgraph.de/sr/
>

+--------------------------------------------------------------+
| Ken Offer                               Office: 512-835-3859 |
| Email: koffer@arlut.utexas.edu             Fax: 512-835-3259 |
| Applied Research Laboratories, University of Texas at Austin |
+--------------------------------------------------------------+





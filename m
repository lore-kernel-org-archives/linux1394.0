Message-ID: <465FC7A6.1030306@s5r6.in-berlin.de>
Date: Fri, 01 Jun 2007 09:15:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <200706010004.l5104aw4010048@turbo.physics.adelaide.edu.au>
In-Reply-To: <200706010004.l5104aw4010048@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net, pieterp@joow.be

Jonathan Woithe wrote:
> Kristian wrote:
>> The algorithm for picking the root now right now is pretty simple: if a CM
>> capable device is already root, then don't change that. Otherwise, make
>> the local Linux node root. ... If it turns out that the cycle clock
>> accuracy is not useful, we could fall back to just preferring a CM capable
>> AV/C device over the local node if such a device is present on the bus.

I.e. among a group of nodes with identical cycle clock accuracy (as
advertised in the bus info block), pick one which looks like an audio
device according to further inspection of the config ROM.

> A slight complication here is that some audio interfaces don't actually make
> use of the AV/C specifications (the MOTUs for example) and therefore won't
> be recognisable as an AV/C device without special attention (which seems
> messy).  In other words, it might end up being rather difficult for the
> kernel to decide that a given device really is an audio interface - and
> hense deserves to be master capable
                 ^^^^^^^^^^^^^^^^^^^^
(Deserves to become root node.  They have to be cycle master capable in
order to be considered as candidates in the first place.)

> - without putting some knowledge of
> these devices into the kernel (which is probably the wrong place for that
> sort of information).

There can be a whitelist of ROM entries which qualify a device to be
preferred in selection of the root node.

However, while tweaking the bus manager strategy, we should try not to
get into conflict with the spec.  In particular, IEEE 1394a-2000
8.4.2.6A mandates that an "enhanced isochronous resource manager
capable" node shall be preferred as root node.  Well, maybe we can
ignore this rule if the present devices on a bus look like as if they
won't require asynchronous streams.
-- 
Stefan Richter
-=====-=-=== -==- ----=
http://arcgraph.de/sr/




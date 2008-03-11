Message-ID: <47D64688.8040800@s5r6.in-berlin.de>
Date: Tue, 11 Mar 2008 09:44:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux-next: semaphore tree merge conflicts
References: <20080311140231.e69c631b.sfr@canb.auug.org.au>	<20080311031827.GA21482@parisc-linux.org>
	<20080311150753.bca0e7e0.sfr@canb.auug.org.au>
In-Reply-To: <20080311150753.bca0e7e0.sfr@canb.auug.org.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: linux-next@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Matthew Wilcox <matthew@wil.cx>

Stephen Rothwell wrote:
> On Mon, 10 Mar 2008 21:18:27 -0600 Matthew Wilcox <matthew@wil.cx> wrote:
>> On Tue, Mar 11, 2008 at 02:02:31PM +1100, Stephen Rothwell wrote:
>>> the ieee1394 next tree has removed an include of linux/rwsem.h

>> Unless they're deleting this line:
>>
>> static DECLARE_RWSEM(idr_rwsem);
> 
> Which they do.  However they add
> 
> DECLARE_RWSEM(fw_device_rwsem);
> 
>> that would be a bug on their part.
> 
> So, I guess it is still a bug.

The static idr_rwsem has been replaced by the extern fw_device_rwsem.
fw_device_rwsem is declared in fw-device.h.
fw-device.h includes linux/rwsem.h.

All users of fw_device_rwsem necessarily include fw-device.h and thus 
linux/rwsem.h.

(Usually I simply include all headers directly in the file which uses 
them.  Don't know exactly why I chose to do it otherwise this time.)
-- 
Stefan Richter
-=====-==--- --== -=-==
http://arcgraph.de/sr/




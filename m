Message-ID: <42014C33.3000308@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
References: <41FDAF7A.2050901@osdl.org> <20050202182910.GB21958@conscoop.ottawa.on.ca> <20050202204335.GA19829@phunnypharm.org>
In-Reply-To: <20050202204335.GA19829@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 14:16:09 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

Ben Collins wrote:
> On Wed, Feb 02, 2005 at 01:29:10PM -0500, Jody McIntyre wrote:
> 
>>On Sun, Jan 30, 2005 at 08:09:30PM -0800, Randy.Dunlap wrote:
>>
>>>pcilynx: reduce stack usage in add_card(),
>>>from 800 to 308 bytes (on i386), by dynamically allocating
>>>	struct i2c_adapter i2c_adapter;  /* 492 bytes */
>>
>>Looks good, works fine with my pcilynx.  I've applied this to my tree
>>and will send it upstream early next week.  Can someone put it in SVN?
> 
> 
> Leave the upstream syncing to the linux1394 maintainers please. Reduces
> our work.

Who is actively maintaining linux-1394 now?
It seems ... uhm... confused.

> I'm sure Dan will apply it soon to svn.


-- 
~Randy




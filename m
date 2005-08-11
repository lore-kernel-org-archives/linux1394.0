Message-ID: <42FBC624.2000904@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com>	 <42F9FE75.70409@s5r6.in-berlin.de>	 <533df3cf05081013492a30a6bd@mail.gmail.com>	 <42FB8FD6.4000004@s5r6.in-berlin.de> <533df3cf05081112521e9006ad@mail.gmail.com>
In-Reply-To: <533df3cf05081112521e9006ad@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 11 14:43:42 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Michal Porzuczek <mporzuczek@gmail.com>

Michal Porzuczek wrote:
> I'm not sure about it being AV/C, how do I check that?

Gscanbus detects AV/C units and has a UI with AV/C controls.

Or are these FCP commands/ responses (IEC 61883-1)?

> With the arm commands what do I put for the start and length of the
> address? And should I call raw1394_arm_register together with
> raw1394_arm_buf?

I am not a libraw1394 user myself, so I am not entirely sure about all 
this. I don't know more about it than is documented. Somebody please 
correct me where I'm wrong or imprecise.

The start and length depends on your protocol. It should reflect the CSR 
range for the response telegram (if that is how your protocol works). It 
seems the kernel will keep an internal memory buffer for this range, and 
you copy to or from this kernel buffer by means of 
raw1394_arm_{s,g}et_buf. (I'll mention an exception to this rule below.)

> Furthermore, how exactly do the tags work? I read the libraw1394
> documents but I'm still a bit confused by how the tags work.

If you register an own tag handler ( = handler for incoming responses to 
async requests you sent beforehand) or arm tag handler ( = handler for 
incoming requests to the mapped address range), you can put anything you 
like into the tag. It could for example be a unique identifier that 
helps your program keep track of which request a response belongs to.

If you use libraw1394's own default tag handlers, the tag is the address 
of a struct raw1394_reqhandle. You have to create and initialize this 
struct first.

> Finally, if I do raw1394_raw_register do I have to change the
> access_rights/notifacation_options/client_transactions depending on
> whether I do Writes/Reads/Locks?

Of course you have to set all flags you need. If it is true that your 
camera wants to write its response telegrams to the PC's CSRs, you have 
to allow writes and have your program notified for writes.

Alternatively, but not at the same time, you could set these flags in 
client_transactions. In that case I suppose there is no kernel buffer 
behind the address. Instead, your handler is responsible to generate 
responses to incoming requests to the registered address range on the 
fly, and within a certain timeframe. In case you wonder how to generate 
a response --- I would not know.
-- 
Stefan Richter
-=====-=-=-= =--- -=-==
http://arcgraph.de/sr/




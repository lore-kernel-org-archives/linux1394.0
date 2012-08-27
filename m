Date: Mon, 27 Aug 2012 08:04:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: missing selfID.i
Message-ID: <20120827080426.7a71e572@stein>
In-Reply-To: <503AFE3E.2090808@gatzka.org>
References: <503AFE3E.2090808@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sf.net

On Aug 27 Stephan Gatzka wrote:
> Finally the problem of the missing selfID.i information in 
> find_and_insert_self_id (ohci.c) hit me.
> 
> Later on in fw_node_create this information is used to set 
> node->initiated_reset. Without this it seems that the event 
> FW_NODE_INITIATED_RESET is not created and some work triggered by 
> fw_node_event (core-device.c) is not done. For me it looks that the 
> probe() routine of upper layer drivers (i.e. net.c) will not be called.
> 
> I think it might be debatable to rely so heavily on the initiated reset 
> bit in the selfID packet because it is clearly marked optional in the 
> 1394 standard.

Oops, you are right:  While it is mandatory in 1394a-2000 4.3.4.1 and
1394-2008 16.3.2.1 (alpha self-ID packets), it is indeed optional in
1394b-2002 16.3.3.1 and 1394-2008 16.3.3.1 (beta self-ID packets).

Speaking for myself, this change was overlooked rather than knowingly
ignored.  I suppose Kristian missed it too.

> Nevertheless, I contacted Texas Instruments and got the information how 
> to gather the "initiated reset" bit out of the TSB41BA3D phy. 
> Incorporated this fixed the problem.
> 
> Than I asked TI if they agree that I can apply this to an open source 
> driver or if they consider this information confidentially. I said to 
> them that the best solution would be to document this in the data sheet.
> 
> After some time they told me that I have the permission to use that 
> information in an open source driver, but at the moment they do not want 
> to change the data sheet.
> 
> My question is if I can send this patch upstream even though it is not 
> documented in the data sheet?

Sure you can.  If we only implemented for hardware behavior as documented,
the kernel wouldn't quite work. :-/

However, in light of what the 1394 spec says, it seems better to generally
rescan the Configuration ROM of all beta nodes regardless whether they have
the i bit set.  (Perhaps we can keep track whether a node was seen to set
the bit in the past and is thus known to implement the bit...)
-- 
Stefan Richter
-=====-===-- =--- ==-==
http://arcgraph.de/sr/


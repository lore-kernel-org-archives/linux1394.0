Message-ID: <4518E697.5050503@s5r6.in-berlin.de>
Date: Tue, 26 Sep 2006 10:36:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
In-Reply-To: <200609241701.23365.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> Here is another submission of the raw1394 sandbox patch based on Linux 
> Capabilities to continue dialog. The next submission will be a more proper 
> patch submission including Documentation updates.
> 
> This includes some of Stefan's suggestions as well as preventing access to the 
> space above configROM when the node is using the SBP-2 driver. Hmm... I just 
> thought of something, should we be concerned wehn ignore_driver is set on the 
> SBP-2 unit directory of a node?

We should if we want to protect data. We don't need to if we want to
protect "live data".

> It might be better design to have a framework where protocol drivers can 
> indicate what is accessible, but again, this is purely meant to scratch a 
> very irritating itch and practically speaking I do not see much need for  
> flexibility.

(As mentioned before, a concept which switches access types
conditionally _on_ rather than switching them conditionally off would be
arguably more secure. But then, neither can this be ultimately secure
--- in the theoretical cases of multi-unit devices or of badly placed
non-standard CSRs --- nor does this seem really necessary to address
most of raw1394 related security concerns.)

...
>  static int handle_async_request(struct file_info *fi,
>                                 struct pending_request *req, int node)
>  {
>         unsigned long flags;
>         struct hpsb_packet *packet = NULL;
>         u64 addr = req->req.address & 0xffffffffffffULL;
> +       struct device_driver *sbp2_driver =
> +               driver_find("sbp2", &ieee1394_bus_type);
> +
> +       /* A comprehensive and concise security/privacy rule to disallow
> +        * access to initial memory and private memory spaces of nodes unless
> +        * SYS_RAWIO capability is present! Also, prevent access to SBP-2
> +        * unit space that could allow bypassing filesystem security.
> +        */
> +       if (!capable(CAP_SYS_RAWIO) &&
> +           req->req.type != RAW1394_REQ_ASYNC_STREAM && /* addr undefined */
> +           (addr < CSR1212_REGISTER_SPACE_BASE || /* initial memory */
> +            (addr >= CSR1212_UNITS_SPACE_BASE && sbp2_driver && /* sbp2 unit */
> +             driver_find_device(sbp2_driver, NULL, &node, is_device_sbp2))))
> +               return -EPERM;
...

I find the list search in driver_find and then in driver_find_device
somewhat costly. I will check all my SBP-2 devices for where their agent
registers are located. It appears from the spec that we could filter
them statically.

Furthermore, shouldn't we protect CSR_STATE_CLEAR...CSR_RESET_START from
write access?
-- 
Stefan Richter
-=====-=-==- =--= ==-=-
http://arcgraph.de/sr/




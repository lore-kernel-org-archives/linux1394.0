Message-ID: <4C57CDD0.3000104@s5r6.in-berlin.de>
Date: Tue, 03 Aug 2010 10:05:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev
	ABI v4 kernel header
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
In-Reply-To: <AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
>> Stefan Richter (11):
>>      Fix double free in raw1394_destroy_handle.
> 
> This is a problem. You seem to be confusing the raw1394_handle for its
> nested (mode) handle. In the first hunk, if we fail to get fw_handle,
> then we return NULL, but nothing has deallocated the raw1394 handle.
> Also, the placement into an else is arbitrary due to preceding
> successes already returning.
> 
> In the second hunk, raw1394_destroy_handle() now leaks the raw1394
> handle. The mode-specific handle does not even have access to the
> raw1394 handle in order to deallocate it.

You are right.  The inconsistent naming of raw1394/fw/ieee1394_handle
instance variables notwithstanding, I wonder how I missed that.

The double free bug trace from FFADO is more likely a FFADO bug then.
Curious though why it is only reported if FFADO runs on the fw backend
but not when run on the ieee1394 backend...

Should the rest of the patches (as far as they aren't as buggy as this
one) be rebased onto the parent of the bogus patch, or shall the history
remain as is and only a revert commit appended?
-- 
Stefan Richter
-=====-==-=- =--- ---==
http://arcgraph.de/sr/




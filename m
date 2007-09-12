Message-ID: <46E839C2.50007@s5r6.in-berlin.de>
Date: Wed, 12 Sep 2007 21:10:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] replace fw_notify() and fw_error() with dev_notice()
	and	dev_err() (and printk() sometimes)
References: <20070912163025.GA2865@redhat.com>
In-Reply-To: <20070912163025.GA2865@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> In response to the update of http://wiki.linux1394.org/ToDo and a slow
> Monday, I wrote this patch, which replaces fw_notify() and fw_error()
> with dev_notice() and dev_err().

Thanks, I will look at it in detail later.  For now I have one "major"
and two minor requests WRT submission format:

  - In future submissions, please add the Signed-off-by: line to your
    patches in order to certify what the  "Developer's Certificate of
    Origin" is saying, see section 12 of
    Documentation/SubmittingPatches.
    http://lxr.linux.no/source/Documentation/SubmittingPatches

  - If your mail user agent supports it, put the patch inline rather
    than attaching it.  That way it can be easier quoted in replies.
    http://marc.info/?l=linux-kernel&m=118956867412594 has hints on some
    MUAs.

  - When generating the diff, an additional diffstat above the diff is
    very helpful if the patch is larger or touches multiple files.
    Also, the "-p" option to diff is very appreciated to make the diff
    much more readable.  If you use tools like quilt or git etc. to
    generate diffs, they either do the diffstat and -p thing by default
    or can be configured to do so.

Thanks,
-- 
Stefan Richter
-=====-=-=== =--= -==--
http://arcgraph.de/sr/




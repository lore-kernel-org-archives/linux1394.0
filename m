Message-ID: <487FCC5F.1030804@s5r6.in-berlin.de>
Date: Fri, 18 Jul 2008 00:49:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch v2] fw_send_request_sync()
References: <20080717194730.GA30531@redhat.com>
In-Reply-To: <20080717194730.GA30531@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Now cleaned up to pass checkpatch.pl:

Good. :-)

> Also, this adds a retry paramater to the control structure, and uses 0
> in the current set of call to fw_send_request_sync(), making its
> behavior identical to the old code.  We can now consider what the
> proper retry behavior should be for each of calls.

Right, we should look through the callers whether they need to do 
something about RCODE_BUSY.  For example, config ROM reading and SBP-2 
fetch agent reset have higher-level failure handling loops around them; 
although the latter may be considered too high-level (the SCSI error 
handler cascade).

Since you are certainly going to post patches frequently, I have got two 
requests for future postings:

  1. Write a changelog with the future audience in mind.  You know, your
     grandchildren who examine the git history in Linus' grandchildren's
     repo.  Things like diffstat...

>  fw-card.c        |   54 ++++++++++++++++++-----------------------------------
>  fw-device.c      |   50 ++++++++++++++++---------------------------------
>  fw-sbp2.c        |   56 ++++++++++++++++++++++++++-----------------------------
>  fw-transaction.c |   29 ++++++++++++++++++++++++++++
>  fw-transaction.h |   37 ++++++++++++++++++++++++++++++++++++
>  5 files changed, 129 insertions(+), 97 deletions(-)

     ...or which tree you generated the diff against don't belong into
     the changelog, but what the patch is meant to do (if that's not
     obvious from the patch title already), the outcome of previous
     discussions if it's a non-trivial issue, bugzilla pointers etc. and
     of course the sign-off:

> Signed-off-by: Jay Fenlason <fenlason@redhat.com>

  2. All the other information like diffstat (there should generally
     always be one in the patch posting), to which tree the patch is
     applicable, changes to the patch since you last posted it etc.
     should go _after_ the changelog and signoff beneath a "---"
     delimiter line.

     It's because committers are lazy and want "quilt import" or "git am"
     do all the work for them.  They are even too lazy to modify the
     "-p1" default for applying patches, hence they get grumpy if they
     receive paths like this:

> --- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-card.c	2008-07-17 14:35:18.000000000 -0400
> +++ ../../firewire/srs-2/fw-card.c	2008-07-17 15:19:56.000000000 -0400

     This should be "+++ whatever/drivers/firewire/fw-card.c".

I overcame my laziness and edited it here and will also modify the 
changelog before I commit.  Actually it's not just about accommodating a 
pigheaded maintainer, it's also that maybe other people may want to 
quickly apply and try a patch of yours straight from their inbox.

There is also some literature on the topic of patch submission, like 
"the perfect patch" by akpm, or a certain text in linux/Documentation.

BTW, patch management tools like "quilt refresh" or "git format-patch" 
and the likes help with some aspects of getting it into canonical patch 
format before submission.  Using quilt or git or guilt or something else 
in that direction also helps tremendously with parallel work on own and 
others changes (like rebasing your work after upstream update, splitting 
or combining or reordering your patches, writing a changelog on the day 
after, etc.).  --- Hmm, what am I saying, you certainly already worked 
with patch queues that are much more massive than what I ever dealt with...


Now to your patch:

On i868, I get
   43976   drivers/firewire/firewire-core.ko
   19234   drivers/firewire/firewire-sbp2.ko
before and
   44349   drivers/firewire/firewire-core.ko
   18894   drivers/firewire/firewire-sbp2.ko
after.  Perhaps the increase in size of fw-core is due to struct 
fw_sync_transaction as encapsulation of function call arguments.  I'll 
test tomorrow or so whether exploding this into separate call arguments 
makes a difference.  At the moment I'd favour the latter anyway because 
it seems clearer to me, but I will have to try the modification to be 
sure about that.

[...]
> +static void
> +send_request_sync_callback(struct fw_card *card, int rcode,
> +			   void *payload, size_t length, void *data)
> +{
> +	struct fw_sync_transaction *t = data;
> +
> +	if (rcode == RCODE_COMPLETE && t->out_length
> +	    && length <= t->out_length) {
> +		memcpy(t->out_data, payload, length);

The current callers only have length == 4 or 8 or so, and any callers 
will by nature not be in hot paths --- but nevertheless there might be 
ways to avoid the memcpy here.

> +		t->out_length = length;
> +	} else
> +		t->out_length = 0;
> +	t->rcode = rcode;
> +	complete(&t->done);
> +}
> +
> +void
> +fw_send_request_sync(struct fw_sync_transaction *t)
> +{
> +	init_completion(&t->done);
> +	do {
> +		fw_send_request(t->card, &t->transaction, t->tcode, t->node_id,
> +				t->generation, t->speed, t->offset, t->in_data,
> +				t->in_length, send_request_sync_callback, t);
> +		wait_for_completion(&t->done);
> +	} while (t->rcode == RCODE_BUSY && t->retries--);
> +}
> +EXPORT_SYMBOL(fw_send_request_sync);

New exported symbols should usually have a kerneldoc comment.  It's not 
a big deal here though; it's not like the fw-core API would be used all 
over the kernel.

Anyway, I'll take the patch in this form unless something else comes up 
when I play with it at the weekend.

Another thing is that the removal of wait_for_completion at the call 
sites _may_ make one or another #include <linux/completion.h> 
unnecessary.  But several #inludes in fw-core are in disarray anyway and 
I plan to clean them all up RSN.
-- 
Stefan Richter
-=====-==--- -=== =---=
http://arcgraph.de/sr/




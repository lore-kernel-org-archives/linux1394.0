Message-ID: <4088824A.3010007@exavio.com.cn>
From: Yao Peter <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix sleeping while holding rwlock in highlevel.c
References: <408733E4.8000403@exavio.com.cn> <20040422131929.GB3647@phunnypharm.org> <40887768.5090807@exavio.com.cn> <20040423014952.GP3647@phunnypharm.org>
In-Reply-To: <20040423014952.GP3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 19:43:04 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Fri, Apr 23, 2004 at 09:54:48AM +0800, Yao Peter wrote:
> 
>>Ben Collins wrote:
>>
>>>On Thu, Apr 22, 2004 at 10:54:28AM +0800, Yao Peter wrote:
>>>
>>>
>>>>Hi,
>>>>I found a bug in 2.4 branch, which causes sleeping while holding a rwlock.
>>>>The bug happens when driver calls nodemgr_remove_host(or other
>>>>remove_host and add_host routines) in highlevel_remove_host. I add a
>>>>semaphore to serialize all accesses to hl_drivers in process context
>>>>which can sleep, and still use the original rwlock to serialize accesses
>>>
>>>>from irq context.
>>>
>>>>Thanks.
>>>
>>>
>>>Why not just get rid of the hl_drivers_lock altogether then?
>>>
>>
>>Because the list is accessed from both process context and irq context. 
>>To be blank, I don't know how to get rid of it. I don't think the patch 
>>is nice, too. The bug is there, hope someone can fix it in a better way.
> 
> 
> Yeah, but you only grab the rwlock for write cases, so it's useless with
> your patch. Check the 2.6 branch to see  how it's done there. I'm
> pretty sure it only uses a semaphore.
> 

No, you miss something in the patch. The rwlock is grabed both for write 
cases and read cases:
void highlevel_host_reset(struct hpsb_host *host)
{
         struct list_head *entry;
         struct hpsb_highlevel *hl;

         read_lock(&hl_drivers_lock);
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ //THIS IS STILL THERE
         list_for_each(entry, &hl_drivers) {
                 hl = list_entry(entry, struct hpsb_highlevel, hl_list);

                 if (hl->host_reset)
                         hl->host_reset(host);
         }
         read_unlock(&hl_drivers_lock);
}

In 2.6, it is done in another way: we have 2 lists, one for process 
context and one for irq context, and we use a semaphore to protect the 
process list and a rwlock to protect the irq list. This is just another 
way to resolve the problem. I don't think it is better or worse.
My patch is not beautiful, but, I am pretty sure it works. :)
Thanks.

Peter





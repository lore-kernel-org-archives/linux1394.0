Message-ID: <4088ACAC.60801@exavio.com.cn>
From: Yao Peter <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix sleeping while holding rwlock in highlevel.c
References: <408733E4.8000403@exavio.com.cn> <20040423040550.GQ3647@phunnypharm.org>
In-Reply-To: <20040423040550.GQ3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 22:44:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Just to make things more clear :)
This patch works only when we don't modify the list in irq(it's true in 
this case, right?). If we do, it will not work.
I don't know if the 2.6 solution can work in all cases. If you think it 
is better, just port it to 2.4, this bug definitely needs fixing.

In last mail I wrote:
Let me explain a bit. I use a rwlock and a semaphore together to protect
the list, because we have to use the list both in process context and
irq context. When we are just travelling on the list in process context
which can sleep, we grab the semaphore to go; when we want to add/remove
entries to/from the list in process context, we have to grab both the
semaphore and writelock; when we are travelling the list in irq context
which can't sleep, we only grab the readlock. We don't have to grab the
readlock when travelling in process context because in this case we
never modify the list in irq. That's the reason why I removed the
read_lock()'s in the codes you quoted. It will be ok to also grab the
readlock after down() the semaphore, but it is unnecessary.
Does this make sense?

Ben Collins wrote:
> No, I didn't miss it. Right here you remove the read_lock()'s and
> replace them with the semaphore locking.
> 
> 
>>@@ -394,13 +399,13 @@
>>         struct list_head *entry;
>>         struct hpsb_highlevel *hl;
>> 
>>-        read_lock(&hl_drivers_lock);
>>+        down(&hl_drivers_sem);
>>         list_for_each(entry, &hl_drivers) {
>>                 hl = list_entry(entry, struct hpsb_highlevel, hl_list);
>> 		if (hl->add_host)
>> 			hl->add_host(host);
>>         }
>>-        read_unlock(&hl_drivers_lock);
>>+        up(&hl_drivers_sem);
>> }
>> 
>> void highlevel_remove_host(struct hpsb_host *host)
>>@@ -408,7 +413,7 @@
>>         struct list_head *entry;
>>         struct hpsb_highlevel *hl;
>> 
>>-	read_lock(&hl_drivers_lock);
>>+	down(&hl_drivers_sem);
>> 	list_for_each(entry, &hl_drivers) {
>>                 hl = list_entry(entry, struct hpsb_highlevel, hl_list);
>> 
>>@@ -417,7 +422,7 @@
>> 			hpsb_destroy_hostinfo(hl, host);
>> 		}
>>         }
>>-	read_unlock(&hl_drivers_lock);
>>+	up(&hl_drivers_sem);
>> }
>> 
>> void highlevel_host_reset(struct hpsb_host *host)
> 
> 
> 





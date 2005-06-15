Subject: Re: Should xmit loop_iterate *ever* block?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <a09b6309544d03eff8e7414c56a8e037@key.net>
References: <a09b6309544d03eff8e7414c56a8e037@key.net>
Message-Id: <1118843560.6082.66.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 15 07:00:57 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2005-06-11 at 11:31 -0700, Travis Griggs wrote:
> Or block for a long period that is. We have found that from time to a 
> loop_iterate() call on an isoch xmit channel will just block 
> indefinitely. We've put a poll() in front of it to detect when that 
> might happen and put all kinds of bandaids on it. But what I really 
> want to know is why this would _ever_ happen. It seems like you should 
> always be able to write data, even if no one's listening. Thoughts?

raw1394 blocks when there are new new events/messages to process. rawiso
generates the messages that causes the callbacks to fetch more data. It
seems as though DMA is stopping and not waking for some reason. I
suspect you are hitting some unkown bug :-(






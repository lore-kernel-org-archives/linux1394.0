From: Dan Dennedy <dan@dennedy.org>
Subject: Re: malloc/free in ISO packet iterator
References: <43B2B6BF.1000009@joow.be>
In-Reply-To: <43B2B6BF.1000009@joow.be>
MIME-Version: 1.0
Message-Id: <200603031755.49803.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  3 17:58:02 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sf.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sf.net

On Wednesday 28 December 2005 08:01, Pieter Palmers wrote:
> I don't think it is a good idea to include malloc/free inside a timing
> critical callback like _raw1394_iso_recv_packets.
> In my application I give realtime privileges to the thread doing
> raw1394_loop_iterate and therefore this callback runs with realtime
> privileges. Functions like malloc etc are not realtime safe.

Agreed, so I have not forgotten about this. It is flagged for my TODO list. I 
just did a quick analysis, and I believe buf_packets of memory can be safely 
allocated in do_iso_init() and re-used. The change would apply to xmit as 
well. It will use more memory, but such is life; I'd rather not change the 
interface.


From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <20030616211747.B23296@morpheus>
Subject: Re: multiple threads, multiple iso streams, multiple handles...
Message-ID: <11366.1055918253@www67.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 23:38:27 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

You wrote:  
> Both will work. You can either open multiple handles or use one handle 
> in multi-channel mode. I suggest trying multiple handles first, since 
> multi-channel mode imposes some extra restrictions 
> (e.g. packet-per-buffer mode is not available, and the latency will be 
> higher). 
 
What is packet-per-buffer mode ? 
 
> Keep in mind that rawiso transmission and reception is 
> callback-based. Your xmit/recv handler is called from within 
> raw1394_loop_iterate() (usually many times for each call to 
> loop_iterate()). 
 
I think one call to raw1394_loop_iterate() processes exactly one event (i.e.
one callback will be called). 
  
> The other way is to have one thread per handle, and block each thread 
> in raw1394_loop_iterate().  
 
Do you mean I would still have to ensure that the calls to
raw1394_loop_iterate() are serialized ? 
Why ? 
  
Thanks 
Alex 
  

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!





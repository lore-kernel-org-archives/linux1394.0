From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20031208212442.GA29088@indigita.com>
Subject: Re: [PATCH] libraw1394 backwards compatibile iso ABI
Message-ID: <30530.1070953390@www66.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  8 23:04:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

You wrote: 
 
> Here is the libraw1394 half of the patch. 
>  
> -Jim 
... 
>  /* The dma mode when receiving iso data. Must be supported by chipset */ 
>  enum raw1394_iso_dma_recv_mode { 
> -	RAW1394_DMA_DEFAULT = 0,           /* use the default mode, this is 
> BUFFERFILL for ohci */ 
> +	RAW1394_DMA_DEFAULT = -1,           /* use the default mode, this is 
> BUFFERFILL for ohci */ 
>  	RAW1394_DMA_BUFFERFILL = 1,        /* BUFFER_FILL mode */ 
>  	RAW1394_DMA_PACKET_PER_BUFFER = 2  /* PACKET_PER_BUFFER 
mode */ 
>  }; 
 
How about renaming them from RAW1394_DMA_XXX to 
RAW1394_ISO_DMA_XXX ?  
 
(I already sent a patch maybe two weeks ago). 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net






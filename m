From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20040408140518.GM1947@phunnypharm.org>
Subject: Re: kernel oops in 2.4 branch
Message-ID: <21363.1081437604@www42.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  8 08:21:03 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

> > I know there is a tool to map the call trace back to function names, but

> I 
> > forgot its name and how to use it.   
> > Are such bugs still fixed in the 2.4 branch or should I switch to kernel

> 2.6 
> > ?   
>  
> ksymoops 
 
Ok, I got ksyms here. 
The oops message gave me the following addresses: 
ca852241 and ca852476 
 
And this is what I get, am I doing something wrong here ? 
The exact addresses do not appear, but they seem to be not far away from
there. 
 
root@linux:/home/alex# ksyms -m -a|grep ca852 
ca85263c  hpsb_guid_get_entry               [ieee1394] 
ca852674  hpsb_nodeid_get_entry             [ieee1394] 
ca8526ac  hpsb_node_fill_packet             [ieee1394] 
ca8526cc  hpsb_node_read                    [ieee1394] 
ca852700  hpsb_node_write                   [ieee1394] 
ca852734  hpsb_node_lock                    [ieee1394] 
ca852a30  dma_prog_region_init              [ieee1394] 
ca852a50  dma_prog_region_alloc             [ieee1394] 
ca852ab8  dma_prog_region_free              [ieee1394] 
ca852af8  dma_region_init                   [ieee1394] 
ca852b20  dma_region_alloc                  [ieee1394] 
ca852cd0  dma_region_free                   [ieee1394] 
ca852dac  dma_region_sync                   [ieee1394] 
ca852ec0  dma_region_mmap                   [ieee1394] 
ca852d34  dma_region_offset_to_bus          [ieee1394] 
ca852f10  hpsb_iso_stop                     [ieee1394] 
ca852f48  hpsb_iso_shutdown                 [ieee1394] 
 
 
While doing "find / -name blah" and in parallel plugging the device in and
out, I got another oops in 
kjournald (I use ext3), with the last two call trace addresses c01582e6 and
c0111376. 
Here I get: 
 
root@linux:/home/alex# ksyms -m -a|grep c015[78] 
c0158808  journal_recover 
c015709c  journal_flushpage 
 
Hmmm. How do I go on from here ? 
 
Thanks 
Alex 
 

-- 
NEU : GMX Internet.FreeDSL
Ab sofort DSL-Tarif ohne Grundgebühr: http://www.gmx.net/info





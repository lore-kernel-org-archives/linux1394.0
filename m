Message-ID: <45CDBA1B.1090107@s5r6.in-berlin.de>
Date: Sat, 10 Feb 2007 13:27:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fw_iso_buffer (was Re: [PATCH update] ieee1394: video1394: DMA fix)
References: <20070202183848640.00000003564@rodal>	
	<1170490150.19711.3.camel@PISCES.MIT.EDU>	
	<1170573008.26464.11.camel@PISCES.MIT.EDU>	
	<45C5A5C2.3000703@s5r6.in-berlin.de>	
	<1170606585.26464.24.camel@PISCES.MIT.EDU>	
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>	
	<1170724466.4212.6.camel@PISCES.MIT.EDU>	
	<45C8FBCE.3010404@s5r6.in-berlin.de>
	<59ad55d30702090830r25561867i5403f5cc44a2f85b@mail.gmail.com>
In-Reply-To: <59ad55d30702090830r25561867i5403f5cc44a2f85b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

(dropped a lot of Cc's, hope it's OK)

Kristian Høgsberg wrote:
...
> At the core of the iso code is struct fw_iso_buffer:
> 
>  struct fw_iso_buffer {
>          enum dma_data_direction direction;
>          struct page **pages;
>          int page_count;
>  };
> 
> This is basically just an array of pages, mapped for DMA in the
> direction indicated.  Inside the kernel, when you queue up iso
> packets, the packets can specify that part or all of the payload comes
> from an fw_iso_buffer.
...
> As for DMA syncing, I expect to only sync the pages that I actually
> need to touch.  For example, in the callback to handle receive
> packets, I sync the area that hold new data just before notifying user
> space.
...

It might be premature to discuss this before you are ready to post code,
but... AFAIU a struct fw_iso_buffer foo looks like a

	struct {
		enum dma_data_direction direction;
		struct scatterlist *element;
		int element_count;
	} bar;
with
  bar.direction == foo.direction
  bar.element_count == foo.page_count
  bar.element[i].offset == 0
  bar.element[i].length == PAGE_SIZE
  bar.element[i].dma_address == unknown
for all i = 0..page_count.

Did you consider using scatterlists instead of plain lists of pages? You
could then use dma_map_sg() and friends instead of for (;;) {
dma_map_page() and friends; }. Thus you would make use of architecture
specific optimizations for DMA mapping of s/g lists, in particular
concerning the frequency of cache flushes. Or maybe it would make sense
to use struct scatterlist[]s internally in the Juju core, not as part of
Juju's API.

Of course it doesn't matter if you expect those for (;;) loops to
iterate over only a few pages most of the time.
-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/




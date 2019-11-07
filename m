Subject: Re: [PATCH] firewire: ohci: Fix driver for systems with a page size
 >=64k
References: <20191026082029.10358-2-cyrozap@gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <1e3a52c3-db6e-7b67-115f-82f08d16f329@ladisch.de>
Date: Thu, 7 Nov 2019 10:02:49 +0100
MIME-Version: 1.0
In-Reply-To: <20191026082029.10358-2-cyrozap@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Forest Crossman <cyrozap@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Forest Crossman wrote:
> -#define MAX_ASYNC_PAYLOAD	4096
> +#define MAX_ASYNC_PAYLOAD	REQ_COUNT_SIZE

This describes a restriction of the FireWire protocol; 4096 is correct.

> +#define REQ_COUNT_MAX 0xfffc
> +#define REQ_COUNT_SIZE (PAGE_SIZE >= REQ_COUNT_MAX ? REQ_COUNT_MAX : PAGE_SIZE)
> +
>  #define AR_BUFFER_SIZE	(32*1024)
> -#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, PAGE_SIZE)
> +#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, REQ_COUNT_SIZE)
>
>  #define MAX_AR_PACKET_SIZE	(16 + MAX_ASYNC_PAYLOAD + 4)
> -#define AR_WRAPAROUND_PAGES	DIV_ROUND_UP(MAX_AR_PACKET_SIZE, PAGE_SIZE)
> +#define AR_WRAPAROUND_PAGES	DIV_ROUND_UP(MAX_AR_PACKET_SIZE, REQ_COUNT_SIZE)

The driver creates one DMA descriptor for each AR buffer page, and uses
the VM hardware to map the first page(s) again after the end.  This
ensures that the data of each packet is contiguous in the (virtual) ring
buffer memory.

Using DMA buffers smaller than a page will break this mechanism and
lead to data corruption.  (I do not know why your tests did not find
this; probably the AR packets were too small.)

Unless you want to rewrite the AR code, the only way to handle this
correctly is to create multiple DMA descriptors for each page.

And the iso DMA code also might use page-sized buffers.

I'll see if I can find time to write a patch ...


Regards,
Clemens




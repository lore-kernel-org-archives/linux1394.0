Message-ID: <46855F19.5080900@ampex.com>
Date: Fri, 29 Jun 2007 12:35:53 -0700
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: call request_irq before or after hardware initialization?
References: <tkrat.78aa27c59575fdc3@s5r6.in-berlin.de>
In-Reply-To: <tkrat.78aa27c59575fdc3@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org



Hi,

    Most 1394 drivers on Linux, ohci1394 for instance, calls 
request_irq() before
    initializing/enabling hardware chip. I'd like to reverse the order 
so that driver
    can exit the kernel without calling free_irq() if hardware failed. 
Is that ok?
    will it cause side effect? Thanks.


    Li-Juen
   




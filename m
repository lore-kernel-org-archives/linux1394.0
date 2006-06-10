Date: Sat, 10 Jun 2006 15:42:05 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH] kthread conversion: convert ieee1394 from kernel_thread
Message-ID: <20060610144205.GA13850@infradead.org>
References: <20060610143100.GA15536@sergelap.austin.ibm.com>
Mime-Version: 1.0
In-Reply-To: <20060610143100.GA15536@sergelap.austin.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Serge E. Hallyn" <serue@us.ibm.com>
Cc: weihs@ict.tuwien.ac.at, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, "Eric W. Biederman" <ebiederm@xmission.com>, lkml <linux-kernel@vger.kernel.org>

On Sat, Jun 10, 2006 at 09:31:00AM -0500, Serge E. Hallyn wrote:
> Convert ieee1394 from using deprecated kernel_thread to
> kthread api.
> 
> Compiles fine, but unfortunately I am unable to test.

This patch does various things wrong or at least suboptimal.  See
'[PATCH] ieee1394_core: switch to kthread API' sent to the ieee1394-devel
list on the 14th of April for a patch the gets the formalisms right,
although I wasn't able to test it either.





Subject: Re: [PATCH 0/3] Use sbitmap instead of percpu_ida
From: "Martin K. Petersen" <martin.petersen@oracle.com>
References: <20180612190545.10781-1-willy@infradead.org>
 <yq136xols59.fsf@oracle.com>
 <20180615023731.GA5706@bombadil.infradead.org>
Date: Mon, 18 Jun 2018 22:26:13 -0400
In-Reply-To: <20180615023731.GA5706@bombadil.infradead.org> (Matthew Wilcox's
 message of "Thu, 14 Jun 2018 19:37:31 -0700")
Message-ID: <yq1bmc7ikai.fsf@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Wilcox <willy@infradead.org>
Cc: "Martin K. Petersen" <martin.petersen@oracle.com>, linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-usb@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, Juergen Gross <jgross@suse.com>, qla2xxx-upstream@qlogic.com, Kent Overstreet <kent.overstreet@gmail.com>, Jens Axboe <axboe@kernel.dk>


Matthew,

>> Since most of the changes are in scsi or target, should I take this
>> series through my tree?
>
> I'd welcome that.  Nick seems to be inactive as target maintainer;
> his tree on kernel.org hasn't seen any updates in five months.

Applied to 4.19/scsi-queue, thanks!

-- 
Martin K. Petersen	Oracle Linux Engineering




Subject: Re: [PATCH 0/3] Use sbitmap instead of percpu_ida
From: "Martin K. Petersen" <martin.petersen@oracle.com>
References: <20180612190545.10781-1-willy@infradead.org>
Date: Thu, 14 Jun 2018 22:06:58 -0400
In-Reply-To: <20180612190545.10781-1-willy@infradead.org> (Matthew Wilcox's
 message of "Tue, 12 Jun 2018 12:05:42 -0700")
Message-ID: <yq136xols59.fsf@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-usb@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, Juergen Gross <jgross@suse.com>, qla2xxx-upstream@qlogic.com, Kent Overstreet <kent.overstreet@gmail.com>, Jens Axboe <axboe@kernel.dk>


Matthew,

> Removing the percpu_ida code nets over 400 lines of removal.  It's not
> as spectacular as deleting an entire architecture, but it's still a
> worthy reduction in lines of code.

Since most of the changes are in scsi or target, should I take this
series through my tree?

-- 
Martin K. Petersen	Oracle Linux Engineering




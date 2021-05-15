Subject: Re: [PATCH] scsi: target: sbp_target: Remove redundant assignment
 to pg_size
From: "Martin K. Petersen" <martin.petersen@oracle.com>
Message-ID: <yq135uoae1h.fsf@ca-mkp.ca.oracle.com>
References: <1620902977-57076-1-git-send-email-jiapeng.chong@linux.alibaba.com>
Date: Fri, 14 May 2021 23:09:37 -0400
In-Reply-To: <1620902977-57076-1-git-send-email-jiapeng.chong@linux.alibaba.com>
 (Jiapeng Chong's message of "Thu, 13 May 2021 18:49:37 +0800")
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jiapeng Chong <jiapeng.chong@linux.alibaba.com>
Cc: bootc@bootc.net, martin.petersen@oracle.com, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org


Jiapeng,

> Variable pg_size is set to '0x100 << pg_size', but this value is never
> read as it is not used later on, hence it is a redundant assignment
> and can be removed.

Applied to 5.14/scsi-staging, thanks!

-- 
Martin K. Petersen	Oracle Linux Engineering




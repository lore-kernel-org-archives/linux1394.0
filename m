Message-ID: <4C3C22DD.50807@s5r6.in-berlin.de>
Date: Tue, 13 Jul 2010 10:25:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 08/36] drivers/ieee1394: Remove unnecessary casts of
	private_data
References: <cover.1278967120.git.joe@perches.com>
	<e7f254831d031e2d847f7fcf0ecdf992abfad40d.1278967120.git.joe@perches.com>
In-Reply-To: <e7f254831d031e2d847f7fcf0ecdf992abfad40d.1278967120.git.joe@perches.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joe Perches <joe@perches.com>
Cc: linux1394-devel@lists.sourceforge.net, Jiri Kosina <trivial@kernel.org>, linux-kernel@vger.kernel.org

Joe Perches wrote:
> Signed-off-by: Joe Perches <joe@perches.com>
> ---
>  drivers/ieee1394/dv1394.c    |    4 ++--
>  drivers/ieee1394/raw1394.c   |    4 ++--
>  drivers/ieee1394/video1394.c |    6 +++---
>  3 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/ieee1394/dv1394.c b/drivers/ieee1394/dv1394.c
> index f8fcbd0..c5a031b 100644
> --- a/drivers/ieee1394/dv1394.c
> +++ b/drivers/ieee1394/dv1394.c
> @@ -172,7 +172,7 @@ static DEFINE_SPINLOCK(dv1394_cards_lock);
>  
>  static inline struct video_card* file_to_video_card(struct file *file)
>  {
> -	return (struct video_card*) file->private_data;
> +	return file->private_data;
[...]

Committed to linux1394-2.6.git.

drivers/ieee1394/ is both frozen and obsolete code that is scheduled for
removal.  But this change is obvious enough to be applied nevertheless
before that code finally goes away.
-- 
Stefan Richter
-=====-==-=- -=== -==-=
http://arcgraph.de/sr/




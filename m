Subject: Re: [patch 1/1] raw1394: fix sparse warnings (__nocast type)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050707213011.376287000@homer>
References: <20050707213011.376287000@homer>
Message-Id: <1120841503.31822.54.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  8 09:54:17 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: domen@coderock.org
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, Victor Fusco <victor@cetuc.puc-rio.br>

On Thu, 2005-07-07 at 23:30 +0200, domen@coderock.org wrote:
> From: Victor Fusco <victor@cetuc.puc-rio.br>
> Fix the sparse warning "implicit cast to nocast type"
> 
> File/Subsystem: drivers/ieee1394/raw1394.c
> 
> Signed-off-by: Victor Fusco <victor@cetuc.puc-rio.br>
> Signed-off-by: Domen Puncer <domen@coderock.org>
> 
> ---
>  raw1394.c |    2 +-
>  1 files changed, 1 insertion(+), 1 deletion(-)

applied






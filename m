Date: Mon, 31 Aug 2026 18:40:51 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] tools/firewire: nosy-dump: guard close(fd) when reading
 from input file
Message-ID: <20260831094051.GA1799124@sakamocchi.jp>
References: <20260818022034.1895-1-yanlonglong@kylinos.cn>
MIME-Version: 1.0
In-Reply-To: <20260818022034.1895-1-yanlonglong@kylinos.cn>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: longlong yan <yanlonglong@kylinos.cn>
Cc: linux1394-devel@lists.sourceforge.net, takaswie@kernel.org

Hi,

On Tue, Aug 18, 2026 at 10:20:34AM +0800, longlong yan wrote:
> The file descriptor fd is initialized to -1 and only opened via open()
> when the --input option is not used. However, close(fd) is called
> unconditionally at the end of main(), which results in close(-1) and
> a spurious EBADF error when nosy-dump reads from an input file.
> 
> Guard the close() call with "if (fd >= 0)" to match the existing
> conditional cleanup pattern used for the output file handle.
> 
> Signed-off-by: longlong yan <yanlonglong@kylinos.cn>
> ---
>  tools/firewire/nosy-dump.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Applied to for-next branch.
 

Thanks

Takashi Sakamoto



